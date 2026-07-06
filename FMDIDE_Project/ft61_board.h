#ifndef FT61_BOARD_H
#define FT61_BOARD_H

#include "project_types.h"

typedef enum
{
    LED_COLOR_OFF = 0,
    LED_COLOR_GREEN,
    LED_COLOR_BLUE
} LedColor_t;

typedef enum
{
    CHARGE_STATE_IDLE = 0,
    CHARGE_STATE_ACTIVE,
    CHARGE_STATE_FULL
} ChargeState_t;

typedef enum
{
    MODE_SELECT_NONE = 0,
    MODE_SELECT_GREEN,
    MODE_SELECT_BLUE
} ModeSelect_t;

/* 上电稳定延时，保持与官方示例的调用方式一致。 */
void FT61_Board_DelayMs(uchar timeMs);

/* 初始化时钟、GPIO 方向和上下拉配置。 */
void FT61_Board_PowerInitial(void);

/* 初始化 Timer0，作为软件时基来源。 */
void FT61_Board_Timer0Initial(void);

/* 初始化 ADC，用于采样 NTC1 和 NTC2。 */
void FT61_Board_AdcInitial(void);

/* 返回当前累计的软件时基，单位毫秒。 */
ulong FT61_Board_GetTickMs(void);

/* 读取 S1 按键状态，并完成电平极性转换。 */
uchar FT61_Board_ReadPowerKeyPressed(void);

/* 读取 KEY2/KEY3 的接地状态，返回当前选择的颜色模式。 */
ModeSelect_t FT61_Board_ReadModeSelect(void);

/* 读取充电状态引脚，返回空闲、充电中或充满。 */
ChargeState_t FT61_Board_GetChargeState(void);

/* 采样 NTC1，并把 ADC 结果换算成上侧温度值。 */
uchar FT61_Board_ReadTopTemperatureC(void);

/* 采样 NTC2，并把 ADC 结果换算成下侧温度值。 */
uchar FT61_Board_ReadBottomTemperatureC(void);

/* 打开或关闭上侧发热丝输出。 */
void FT61_Board_SetTopHeaterEnabled(uchar enabled);

/* 打开或关闭下侧发热丝输出。 */
void FT61_Board_SetBottomHeaterEnabled(uchar enabled);

/* 控制 3 颗外部双色灯中的某一颗，内部会映射到 6 路 MCU 灯脚。 */
void FT61_Board_SetLed(uchar ledIndex, LedColor_t color);

#endif /* 板级接口头文件结束 */
