#include "ft61_board.h"

#include "board_config.h"
#include "ft61fc65a_regs.h"

/* 基于 Timer0 的软件时基，供应用状态机调度使用。 */
static volatile ulong g_systemTickMs = 0;

/* 最近一次采集到的上侧 NTC 原始 ADC 值，便于调试和后续校准。 */
static volatile uint g_ntcTopRawAdc = 0;

/* 最近一次采集到的下侧 NTC 原始 ADC 值，便于调试和后续校准。 */
static volatile uint g_ntcBottomRawAdc = 0;

static void FT61_SetLed1GreenState(uchar enabled)
{
    APP_LED1_GREEN_OUTPUT = enabled;
}

static void FT61_SetLed1BlueState(uchar enabled)
{
    APP_LED1_BLUE_OUTPUT = enabled;
}

static void FT61_SetLed2GreenState(uchar enabled)
{
    APP_LED2_GREEN_OUTPUT = enabled;
}

static void FT61_SetLed2BlueState(uchar enabled)
{
    APP_LED2_BLUE_OUTPUT = enabled;
}

static void FT61_SetLed3GreenState(uchar enabled)
{
    APP_LED3_GREEN_OUTPUT = enabled;
}

static void FT61_SetLed3BlueState(uchar enabled)
{
    APP_LED3_BLUE_OUTPUT = enabled;
}

static void FT61_Board_SetDualColorLed(uchar greenEnabled, uchar blueEnabled, uchar ledIndex)
{
    switch (ledIndex) {
    case 0:
        FT61_SetLed1GreenState(greenEnabled);
        FT61_SetLed1BlueState(blueEnabled);
        break;

    case 1:
        FT61_SetLed2GreenState(greenEnabled);
        FT61_SetLed2BlueState(blueEnabled);
        break;

    case 2:
    default:
        FT61_SetLed3GreenState(greenEnabled);
        FT61_SetLed3BlueState(blueEnabled);
        break;
    }
}

static uint FT61_Board_GetAdcData(uchar adcChannel)
{
    uchar adcControlValue;

    adcControlValue = ADCON0 & 0B00000111;
    adcControlValue |= (uchar)(adcChannel << 3);
    ADCON0 = adcControlValue;
    NOP();
    NOP();
    GO_DONE = 1;
    NOP();
    while (GO_DONE);

    return (((uint)ADRESH << 8) | ADRESL);
}

static uchar FT61_Board_ConvertNtcToTempC(uint adcValue)
{
    /*
     * 下列阈值仅用于演示，让状态机在真实 NTC 参数尚未拟合前
     * 也能先跑通基础逻辑。
     */
    if (adcValue <= APP_NTC_ADC_THRESHOLD_75C) {
        return APP_TEMP_LEVEL3_C;
    }

    if (adcValue <= APP_NTC_ADC_THRESHOLD_65C) {
        return APP_TEMP_LEVEL2_C;
    }

    if (adcValue <= APP_NTC_ADC_THRESHOLD_55C) {
        return APP_TEMP_LEVEL1_C;
    }

    return 25U;
}

void interrupt ISR(void)
{
    if (T0IE && T0IF) {
        T0IF = 0;
        TMR0 = APP_TIMER0_RELOAD_VALUE;
        g_systemTickMs += APP_TIMER0_PERIOD_MS;
    }
}

void FT61_Board_DelayMs(uchar timeMs)
{
    uchar i;
    uchar j;

    for (i = 0; i < timeMs; i++) {
        for (j = 0; j < 96; j++) {
            NOP();
            NOP();
            NOP();
        }
    }
}

void FT61_Board_PowerInitial(void)
{
    OSCCON = FT61_OSCCON_8MHZ_VALUE;
    INTCON = 0;

    PORTA = APP_PORTA_INIT_VALUE;
    PORTB = APP_PORTB_INIT_VALUE;
    PORTC = APP_PORTC_INIT_VALUE;
    PORTD = APP_PORTD_INIT_VALUE;

    TRISA = APP_TRISA_INIT_VALUE;
    TRISB = APP_TRISB_INIT_VALUE;
    TRISC = APP_TRISC_INIT_VALUE;
    TRISD = APP_TRISD_INIT_VALUE;

    FT61_SWITCH_TO_AUX_BANK();
    WPUA = APP_WPUA_INIT_VALUE;
    WPUB = APP_WPUB_INIT_VALUE;
    WPUC = APP_WPUC_INIT_VALUE;
    WPUD = APP_WPUD_INIT_VALUE;
    WPDA = APP_WPDA_INIT_VALUE;
    WPDB = APP_WPDB_INIT_VALUE;
    WPDC = APP_WPDC_INIT_VALUE;
    WPDD = APP_WPDD_INIT_VALUE;
    FT61_SWITCH_TO_MAIN_BANK();

    OPTION = FT61_OPTION_POWER_VALUE;
    g_systemTickMs = 0;
    g_ntcTopRawAdc = 0;
    g_ntcBottomRawAdc = 0;
}

void FT61_Board_Timer0Initial(void)
{
    OPTION = APP_TIMER0_OPTION_VALUE;
    TMR0 = APP_TIMER0_RELOAD_VALUE;
    T0IF = 0;
    T0CON0 = APP_TIMER0_CONTROL_VALUE;
    T0IE = 1;
}

void FT61_Board_AdcInitial(void)
{
    ADCON0 = (uchar)(APP_ADC_CHANNEL_NTC1 << 3);
    /* 使能 AN2(NTC2) 与 AN4(NTC1)，其余相关引脚按数字功能使用。 */
    ANSEL0 = 0B00010100;
    ANSEL1 = 0B00000000;

    FT61_SWITCH_TO_AUX_BANK();
    ANSEL2 = 0B00000000;
    ANSEL3 = 0B00000000;
    FT61_SWITCH_TO_MAIN_BANK();

    ADCON1 = APP_ADCON1_INIT_VALUE;
    ADCON2 = APP_ADCON2_INIT_VALUE;
    ADCON3 = APP_ADCON3_INIT_VALUE;
    ADCMPH = 0;
    LEBCON = 0;
    ADDLY = 0;
    ADON = 1;
    FT61_Board_DelayMs(1);
}

ulong FT61_Board_GetTickMs(void)
{
    return g_systemTickMs;
}

uchar FT61_Board_ReadPowerKeyPressed(void)
{
    if (APP_KEY_POWER == 0) {
        return TRUE;
    }

    return FALSE;
}

ModeSelect_t FT61_Board_ReadModeSelect(void)
{
    if (APP_KEY_MODE_GREEN == 0) {
        return MODE_SELECT_GREEN;
    }

    if (APP_KEY_MODE_BLUE == 0) {
        return MODE_SELECT_BLUE;
    }

    return MODE_SELECT_NONE;
}

ChargeState_t FT61_Board_GetChargeState(void)
{
    if (APP_CHARGE_ACTIVE_INPUT == 0) {
        return CHARGE_STATE_ACTIVE;
    }

    if (APP_CHARGE_DONE_INPUT == 0) {
        return CHARGE_STATE_FULL;
    }

    return CHARGE_STATE_IDLE;
}

uchar FT61_Board_ReadTopTemperatureC(void)
{
    g_ntcTopRawAdc = FT61_Board_GetAdcData(APP_ADC_CHANNEL_NTC1);
    return FT61_Board_ConvertNtcToTempC(g_ntcTopRawAdc);
}

uchar FT61_Board_ReadBottomTemperatureC(void)
{
    g_ntcBottomRawAdc = FT61_Board_GetAdcData(APP_ADC_CHANNEL_NTC2);
    return FT61_Board_ConvertNtcToTempC(g_ntcBottomRawAdc);
}

void FT61_Board_SetTopHeaterEnabled(uchar enabled)
{
    APP_HEATER_TOP_OUTPUT = enabled;
}

void FT61_Board_SetBottomHeaterEnabled(uchar enabled)
{
    APP_HEATER_BOTTOM_OUTPUT = enabled;
}

void FT61_Board_SetLed(uchar ledIndex, LedColor_t color)
{
    switch (ledIndex) {
    case 0:
        if (color == LED_COLOR_GREEN) {
            FT61_Board_SetDualColorLed(TRUE, FALSE, 0);
        } else if (color == LED_COLOR_BLUE) {
            FT61_Board_SetDualColorLed(FALSE, TRUE, 0);
        } else {
            FT61_Board_SetDualColorLed(FALSE, FALSE, 0);
        }
        break;

    case 1:
        if (color == LED_COLOR_GREEN) {
            FT61_Board_SetDualColorLed(TRUE, FALSE, 1);
        } else if (color == LED_COLOR_BLUE) {
            FT61_Board_SetDualColorLed(FALSE, TRUE, 1);
        } else {
            FT61_Board_SetDualColorLed(FALSE, FALSE, 1);
        }
        break;

    case 2:
    default:
        if (color == LED_COLOR_GREEN) {
            FT61_Board_SetDualColorLed(TRUE, FALSE, 2);
        } else if (color == LED_COLOR_BLUE) {
            FT61_Board_SetDualColorLed(FALSE, TRUE, 2);
        } else {
            FT61_Board_SetDualColorLed(FALSE, FALSE, 2);
        }
        break;
    }
}
