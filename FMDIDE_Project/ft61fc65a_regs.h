#ifndef FT61FC65A_REGS_H
#define FT61FC65A_REGS_H

#include "SYSCFG.h"
#include "project_types.h"

/*
 * 所有 SFR 名称直接使用 FMDIDE 提供的 FT61FC6X.h，
 */

/* 访问 AUX 页寄存器前，切换到 BANK4~BANK7。 */
#define FT61_SWITCH_TO_AUX_BANK()   do { AUXPGE = 1; } while (0)

/* AUX 页寄存器访问完成后，切回 BANK0~BANK3。 */
#define FT61_SWITCH_TO_MAIN_BANK()  do { AUXPGE = 0; } while (0)

/* 官方示例常用的内部 8MHz 时钟配置值。 */
#define FT61_OSCCON_8MHZ_VALUE      0B01100001

/* 上电基础初始化时使用的 OPTION 默认值。 */
#define FT61_OPTION_POWER_VALUE     0B00001000

#endif /* 寄存器适配头文件结束 */
