#ifndef BOARD_CONFIG_H
#define BOARD_CONFIG_H

#include "project_types.h"

/*
 * 引脚映射来源：
 * E:\ProjectTemp\睫毛夹资料\SCH_PH2580-MAIN_60625_2026-06-25.pdf
 *
 * 原理图里 MCU 侧有 6 路灯控制脚，经过 R7~R12 后接到外部 3 颗双色灯：
 * MCU LED1/LED3/LED5 置高时，对应外部 LED1/LED2/LED3 亮绿色。
 * MCU LED2/LED4/LED6 置高时，对应外部 LED1/LED2/LED3 亮蓝色。
 *
 * U2 = FT61FC65A-TRB
 * KEY2    -> pin4  -> PC7 / AN17 / ISPDAT1
 * KEY3    -> pin5  -> PA1 / AN19 / OSC1
 * KEY1    -> pin6  -> PA2 / AN20 / OSC2
 * CH      -> pin8  -> PA3 / AN21 / P1A0N
 * CHRG    -> pin10 -> PB2 / AN0 / MCLRB
 * HOT-BOT -> pin11 -> PB3 / AN1
 * NTC2    -> pin12 -> PD4 / AN2
 * HOT-TOP -> pin13 -> PB4 / AN3
 * NTC1    -> pin14 -> PB5 / AN4
 * LED1    -> pin15 -> PB6 / AN5
 * LED2    -> pin16 -> PB7 / AN6
 * LED3    -> pin17 -> PC0 / AN7
 * LED4    -> pin18 -> PC1 / AN8
 * LED5    -> pin19 -> PC2 / AN9
 * LED6    -> pin20 -> PC3 / AN11
 */

/* KEY2 为低电平时，选择绿灯加热模式。 */
#define APP_KEY_MODE_GREEN          PC7

/* KEY3 为低电平时，选择蓝灯加热模式。 */
#define APP_KEY_MODE_BLUE           PA1

/* S1 兼作长按开关键和短按调档键。 */
#define APP_KEY_POWER               PA2

/* CH 为低电平时，表示充电芯片上报已充满。 */
#define APP_CHARGE_DONE_INPUT       PA3

/* CHRG 为低电平时，表示当前正在充电。 */
#define APP_CHARGE_ACTIVE_INPUT     PB2

/* HOT-BOT 为下侧发热丝驱动输出。 */
#define APP_HEATER_BOTTOM_OUTPUT    PB3

/* HOT-TOP 为上侧发热丝驱动输出。 */
#define APP_HEATER_TOP_OUTPUT       PB4

/* MCU LED1 对应外部第 1 颗灯的绿色通道。 */
#define APP_LED1_GREEN_OUTPUT       PB6

/* MCU LED2 对应外部第 1 颗灯的蓝色通道。 */
#define APP_LED1_BLUE_OUTPUT        PB7

/* MCU LED3 对应外部第 2 颗灯的绿色通道。 */
#define APP_LED2_GREEN_OUTPUT       PC0

/* MCU LED4 对应外部第 2 颗灯的蓝色通道。 */
#define APP_LED2_BLUE_OUTPUT        PC1

/* MCU LED5 对应外部第 3 颗灯的绿色通道。 */
#define APP_LED3_GREEN_OUTPUT       PC2

/* MCU LED6 对应外部第 3 颗灯的蓝色通道。 */
#define APP_LED3_BLUE_OUTPUT        PC3

/* AN4 对应 PB5 上的 NTC1 温度采样点。 */
#define APP_ADC_CHANNEL_NTC1        0x04

/* AN2 对应 PD4 上的 NTC2 温度采样点。 */
#define APP_ADC_CHANNEL_NTC2        0x02

/* 应用状态机的主调度周期。 */
#define APP_TASK_PERIOD_MS          10UL

/* 当前 Timer0 配置下的溢出节拍周期。 */
#define APP_TIMER0_PERIOD_MS        8UL

/* 按键消抖所需的连续采样次数。 */
#define APP_KEY_DEBOUNCE_TICKS      3U

/* 开关机使用的长按判定时长。 */
#define APP_KEY_LONG_PRESS_MS       1000UL

/* 充电跑马灯的步进周期。 */
#define APP_CHARGE_MARQUEE_MS       200UL

/* 1 档目标温度。 */
#define APP_TEMP_LEVEL1_C           55U

/* 2 档目标温度。 */
#define APP_TEMP_LEVEL2_C           65U

/* 3 档目标温度。 */
#define APP_TEMP_LEVEL3_C           75U

/* 温控回差，防止加热输出在临界点频繁抖动。 */
#define APP_TEMP_HYSTERESIS_C       2U

/* 本项目使用的 LED 数量。 */
#define APP_LED_COUNT               3U

/* 本项目使用的档位数量。 */
#define APP_LEVEL_COUNT             3U

/* PORTA 上电后的初始输出锁存值。 */
#define APP_PORTA_INIT_VALUE        0B00000000

/* PORTB 上电后的初始输出锁存值。 */
#define APP_PORTB_INIT_VALUE        0B00000000

/* PORTC 上电后的初始输出锁存值。 */
#define APP_PORTC_INIT_VALUE        0B00000000

/* PORTD 上电后的初始输出锁存值。 */
#define APP_PORTD_INIT_VALUE        0B00000000

/* PORTA 方向配置，当前使用到的引脚均保持输入。 */
#define APP_TRISA_INIT_VALUE        0B11111111

/* PORTB 方向配置：PB3/PB4/PB6/PB7 输出，PB2/PB5 输入。 */
#define APP_TRISB_INIT_VALUE        0B00100111

/* PORTC 方向配置：PC0/PC1/PC2/PC3 输出，PC7 输入，其余保持输入。 */
#define APP_TRISC_INIT_VALUE        0B11110000

/* PORTD 当前仅 PD4 作为 NTC2 输入，其余也全部保持输入。 */
#define APP_TRISD_INIT_VALUE        0B11111111

/* 给模式键和电源键使能上拉。 */
#define APP_WPUA_INIT_VALUE         0B00001110

/* 仅给 CHRG 输入使能上拉。 */
#define APP_WPUB_INIT_VALUE         0B00000100

/* 仅给 KEY2 输入使能上拉。 */
#define APP_WPUC_INIT_VALUE         0B10000000

/* PORTD 不使用上拉。 */
#define APP_WPUD_INIT_VALUE         0B00000000

/* PORTA 不使用下拉。 */
#define APP_WPDA_INIT_VALUE         0B00000000

/* PORTB 不使用下拉。 */
#define APP_WPDB_INIT_VALUE         0B00000000

/* PORTC 不使用下拉。 */
#define APP_WPDC_INIT_VALUE         0B00000000

/* PORTD 不使用下拉。 */
#define APP_WPDD_INIT_VALUE         0B00000000

/* Timer0 的 OPTION 配置。 */
#define APP_TIMER0_OPTION_VALUE     0B00000110

/* Timer0 控制寄存器配置，使用指令时钟作为时基。 */
#define APP_TIMER0_CONTROL_VALUE    0x08

/* 用于系统周期节拍的 Timer0 重装值。 */
#define APP_TIMER0_RELOAD_VALUE     0x00

/* ADCON1 配置：结果右对齐，FOSC/64，参考电压为 VSS/VDD。 */
#define APP_ADCON1_INIT_VALUE       0B11100101

/* ADCON2 默认配置，使用软件触发采样。 */
#define APP_ADCON2_INIT_VALUE       0B00000000

/* ADCON3 默认配置，关闭比较和滤波功能。 */
#define APP_ADCON3_INIT_VALUE       0B00000000


#define APP_NTC_ADC_THRESHOLD_55C   2500U


#define APP_NTC_ADC_THRESHOLD_65C   2100U


#define APP_NTC_ADC_THRESHOLD_75C   1700U

typedef enum
{
    HEAT_LEVEL_1 = 0,
    HEAT_LEVEL_2,
    HEAT_LEVEL_3
} HeatLevel_t;


#define BoardConfig_GetTargetTempC(level) \
    (((level) == HEAT_LEVEL_3) ? APP_TEMP_LEVEL3_C : \
    (((level) == HEAT_LEVEL_2) ? APP_TEMP_LEVEL2_C : APP_TEMP_LEVEL1_C))

#endif /* 板级配置头文件结束 */
