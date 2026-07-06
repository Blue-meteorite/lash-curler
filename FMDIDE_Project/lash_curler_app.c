#include "lash_curler_app.h"

#include "board_config.h"
#include "ft61_board.h"

typedef enum
{
    APP_STATE_OFF = 0,
    APP_STATE_ON
} AppState_t;

typedef struct
{
    uchar stablePressed;         /* 消抖后的按键状态，1 表示按键处于按下状态。 */
    uchar debounceTicks;         /* 按键消抖使用的连续采样计数。 */
    ulong pressStartMs;          /* 按键稳定按下时记录的起始时刻。 */
    uchar longPressReported;     /* 防止一次长按被重复上报。 */
    uchar shortPressEvent;       /* 短按释放后产生的一次性事件标志。 */
    uchar longPressEvent;        /* 检测到长按后产生的一次性事件标志。 */
} PowerKey_t;

typedef struct
{
    AppState_t state;            /* 当前应用电源状态。 */
    ModeSelect_t mode;           /* 由 KEY2/KEY3 选择的绿灯或蓝灯模式。 */
    HeatLevel_t level;           /* 当前加热档位，范围为 1 到 3 档。 */
    ulong lastTaskMs;            /* 上一次执行应用状态机的时间戳。 */
    ulong marqueeLastMs;         /* 上一次推进充电跑马灯的时间戳。 */
    uchar marqueeIndex;          /* 当前跑马灯点亮的 LED 序号。 */
    PowerKey_t powerKey;         /* S1 按键的消抖和事件上下文。 */
} LashCurlerContext_t;

static LashCurlerContext_t g_lashCurlerApp;

/* 同时关闭上下两路发热丝，用于关机和充电场景。 */
static void App_SetAllHeatersOff(void)
{
    FT61_Board_SetTopHeaterEnabled(FALSE);
    FT61_Board_SetBottomHeaterEnabled(FALSE);
}

/* 根据当前模式返回对应的灯光颜色，绿模式亮绿灯，蓝模式亮蓝灯。 */
static LedColor_t App_GetModeColor(ModeSelect_t mode)
{
    if (mode == MODE_SELECT_GREEN) {
        return LED_COLOR_GREEN;
    }

    if (mode == MODE_SELECT_BLUE) {
        return LED_COLOR_BLUE;
    }

    return LED_COLOR_OFF;
}

/* 关闭全部档位指示灯，常用于关机或状态切换前清屏。 */
static void App_SetAllLedsOff(void)
{
    uchar ledIndex;

    for (ledIndex = 0; ledIndex < APP_LED_COUNT; ledIndex++) {
        FT61_Board_SetLed(ledIndex, LED_COLOR_OFF);
    }
}

/* 按当前档位点亮 3 颗外部双色灯，用灯数量直接表示 1/2/3 档。 */
static void App_ShowHeatLevel(ModeSelect_t mode, HeatLevel_t level)
{
    uchar ledIndex;
    LedColor_t ledColor;

    ledColor = App_GetModeColor(mode);

    for (ledIndex = 0; ledIndex < APP_LED_COUNT; ledIndex++) {
        if (ledIndex <= (uchar)level) {
            FT61_Board_SetLed(ledIndex, ledColor);
        } else {
            FT61_Board_SetLed(ledIndex, LED_COLOR_OFF);
        }
    }
}

/* 处理充电显示：充电中蓝灯跑马，充满后 3 颗蓝灯常亮。 */
static void App_ShowChargeState(ChargeState_t chargeState, ulong nowMs)
{
    uchar ledIndex;

    if (chargeState == CHARGE_STATE_FULL) {
        for (ledIndex = 0; ledIndex < APP_LED_COUNT; ledIndex++) {
            FT61_Board_SetLed(ledIndex, LED_COLOR_BLUE);
        }
        return;
    }

    if (chargeState == CHARGE_STATE_ACTIVE) {
        if ((nowMs - g_lashCurlerApp.marqueeLastMs) >= APP_CHARGE_MARQUEE_MS) {
            g_lashCurlerApp.marqueeLastMs = nowMs;
            g_lashCurlerApp.marqueeIndex++;
            if (g_lashCurlerApp.marqueeIndex >= APP_LED_COUNT) {
                g_lashCurlerApp.marqueeIndex = 0;
            }
        }

        for (ledIndex = 0; ledIndex < APP_LED_COUNT; ledIndex++) {
            if (ledIndex == g_lashCurlerApp.marqueeIndex) {
                FT61_Board_SetLed(ledIndex, LED_COLOR_BLUE);
            } else {
                FT61_Board_SetLed(ledIndex, LED_COLOR_OFF);
            }
        }
        return;
    }

    App_SetAllLedsOff();
}


static void App_UpdatePowerKey(ulong nowMs)
{
    uchar rawPressed;
    PowerKey_t *powerKey;

    rawPressed = FT61_Board_ReadPowerKeyPressed();
    powerKey = &g_lashCurlerApp.powerKey;
    powerKey->shortPressEvent = FALSE;
    powerKey->longPressEvent = FALSE;

    if (rawPressed != powerKey->stablePressed) {
        powerKey->debounceTicks++;
        if (powerKey->debounceTicks >= APP_KEY_DEBOUNCE_TICKS) {
            powerKey->stablePressed = rawPressed;
            powerKey->debounceTicks = 0;

            if (powerKey->stablePressed == TRUE) {
                powerKey->pressStartMs = nowMs;
                powerKey->longPressReported = FALSE;
            } else if (powerKey->longPressReported == FALSE) {
                powerKey->shortPressEvent = TRUE;
            }
        }
    } else {
        powerKey->debounceTicks = 0;
    }

    if ((powerKey->stablePressed == TRUE) &&
        (powerKey->longPressReported == FALSE) &&
        ((nowMs - powerKey->pressStartMs) >= APP_KEY_LONG_PRESS_MS)) {
        powerKey->longPressReported = TRUE;
        powerKey->longPressEvent = TRUE;
    }
}

/* 开机后记录模式并回到 1 档作为默认档位。 */
static void App_PowerOn(ModeSelect_t mode)
{
    g_lashCurlerApp.state = APP_STATE_ON;
    g_lashCurlerApp.mode = mode;
    g_lashCurlerApp.level = HEAT_LEVEL_1;
}

/* 关机时清空模式和档位，并立即关闭加热与指示灯。 */
static void App_PowerOff(void)
{
    g_lashCurlerApp.state = APP_STATE_OFF;
    g_lashCurlerApp.mode = MODE_SELECT_NONE;
    g_lashCurlerApp.level = HEAT_LEVEL_1;
    App_SetAllHeatersOff();
    App_SetAllLedsOff();
}

/* 依次在 1 档、2 档、3 档之间循环切换。 */
static void App_CycleHeatLevel(void)
{
    switch (g_lashCurlerApp.level) {
    case HEAT_LEVEL_1:
        g_lashCurlerApp.level = HEAT_LEVEL_2;
        break;

    case HEAT_LEVEL_2:
        g_lashCurlerApp.level = HEAT_LEVEL_3;
        break;

    case HEAT_LEVEL_3:
    default:
        g_lashCurlerApp.level = HEAT_LEVEL_1;
        break;
    }
}

/* 按目标温度和回差分别控制上下两路发热丝，避免临界点频繁抖动。 */
static void App_UpdateHeating(void)
{
    uchar currentTopTempC;
    uchar currentBottomTempC;
    uchar targetTempC;

    currentTopTempC = FT61_Board_ReadTopTemperatureC();
    currentBottomTempC = FT61_Board_ReadBottomTemperatureC();
    targetTempC = BoardConfig_GetTargetTempC(g_lashCurlerApp.level);

    if (currentTopTempC >= (uchar)(targetTempC + APP_TEMP_HYSTERESIS_C)) {
        FT61_Board_SetTopHeaterEnabled(FALSE);
    } else if (currentTopTempC <= (uchar)(targetTempC - APP_TEMP_HYSTERESIS_C)) {
        FT61_Board_SetTopHeaterEnabled(TRUE);
    }

    if (currentBottomTempC >= (uchar)(targetTempC + APP_TEMP_HYSTERESIS_C)) {
        FT61_Board_SetBottomHeaterEnabled(FALSE);
    } else if (currentBottomTempC <= (uchar)(targetTempC - APP_TEMP_HYSTERESIS_C)) {
        FT61_Board_SetBottomHeaterEnabled(TRUE);
    }
}

/* 应用核心状态机，统一处理充电、开关机、调档和温控逻辑。 */
static void App_RunStateMachine(ulong nowMs)
{
    ChargeState_t chargeState;
    ModeSelect_t modeSelect;

    chargeState = FT61_Board_GetChargeState();
    modeSelect = FT61_Board_ReadModeSelect();
    App_UpdatePowerKey(nowMs);

    if (chargeState != CHARGE_STATE_IDLE) {
        App_SetAllHeatersOff();
        g_lashCurlerApp.state = APP_STATE_OFF;
        g_lashCurlerApp.mode = MODE_SELECT_NONE;
        g_lashCurlerApp.level = HEAT_LEVEL_1;
        App_ShowChargeState(chargeState, nowMs);
        return;
    }

    if (g_lashCurlerApp.state == APP_STATE_OFF) {
        App_SetAllHeatersOff();/*关机时关闭加热丝*/
        App_SetAllLedsOff();/*关机时关闭指示灯*/

        if (g_lashCurlerApp.powerKey.longPressEvent == TRUE) {
            if ((modeSelect == MODE_SELECT_GREEN) || (modeSelect == MODE_SELECT_BLUE)) {
                App_PowerOn(modeSelect);
            }
        }
        return;
    }

    if (g_lashCurlerApp.powerKey.longPressEvent == TRUE) {
        App_PowerOff();
        return;
    }

    if (g_lashCurlerApp.powerKey.shortPressEvent == TRUE) {
        App_CycleHeatLevel();
    }

    if ((modeSelect != MODE_SELECT_GREEN) && (modeSelect != MODE_SELECT_BLUE)) {
        App_PowerOff();
        return;
    }

    g_lashCurlerApp.mode = modeSelect;
    App_UpdateHeating();
    App_ShowHeatLevel(g_lashCurlerApp.mode, g_lashCurlerApp.level);
}

/* 初始化应用上下文，把所有状态恢复到上电默认值。 */
void LashCurlerApp_Init(void)
{
    g_lashCurlerApp.state = APP_STATE_OFF;
    g_lashCurlerApp.mode = MODE_SELECT_NONE;
    g_lashCurlerApp.level = HEAT_LEVEL_1;
    g_lashCurlerApp.lastTaskMs = 0;
    g_lashCurlerApp.marqueeLastMs = 0;
    g_lashCurlerApp.marqueeIndex = 0;
    g_lashCurlerApp.powerKey.stablePressed = FALSE;
    g_lashCurlerApp.powerKey.debounceTicks = 0;
    g_lashCurlerApp.powerKey.pressStartMs = 0;
    g_lashCurlerApp.powerKey.longPressReported = FALSE;
    g_lashCurlerApp.powerKey.shortPressEvent = FALSE;
    g_lashCurlerApp.powerKey.longPressEvent = FALSE;
    App_PowerOff();
}

/*低功耗模块*/

// void App_EnterLowPowerMode(void)
// {
//     FT61_Board_EnterLowPowerMode();
//     App_PowerOff();
//     App_SetAllLedsOff();
//     App_ShowAllLeds();
//     App_ShowChargeState(CHARGE_STATE_IDLE, 0);
// }

void LashCurlerApp_Task(void)
{
    ulong nowMs;

    nowMs = FT61_Board_GetTickMs();
    if ((nowMs - g_lashCurlerApp.lastTaskMs) < APP_TASK_PERIOD_MS) {
        return;
    }

    g_lashCurlerApp.lastTaskMs = nowMs;
    App_RunStateMachine(nowMs);
}
