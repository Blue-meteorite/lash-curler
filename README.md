# FT61FC65A 睫毛夹固件框架


- 使用 `SYSCFG.h / FT61FC6X.h` 官方寄存器头文件。
- 使用 `POWER_INITIAL / TIMER0_INITIAL / ADC_INITIAL` 这类示例式初始化思路。
- 保留 `main + board + app` 模块化结构，便于后续继续扩展。
- 在关键宏定义、模块接口和核心状态变量旁边补了注释，说明用途。

## 已实现功能

- 充电中：`LED1/LED2/LED3` 以蓝色跑马灯方式循环显示。
- 充满电：`LED1/LED2/LED3` 蓝灯常亮。
- `KEY2` 接地模式：
  - 长按 `S1` 开机。
  - 默认 1 档，`LED1` 亮绿灯，目标温度 `55C`。
  - 短按 `S1` 切到 2 档，`LED1/LED2` 亮绿灯，目标温度 `65C`。
  - 再短按切到 3 档，`LED1/LED2/LED3` 亮绿灯，目标温度 `75C`。
  - 再短按回到 1 档。
  - 长按 `S1` 关机。
- `KEY3` 接地模式：
  - 长按 `S1` 开机。
  - 默认 1 档，`LED1` 亮蓝灯，目标温度 `55C`。
  - 短按 `S1` 切到 2 档，`LED1/LED2` 亮蓝灯，目标温度 `65C`。
  - 再短按切到 3 档，`LED1/LED2/LED3` 亮蓝灯，目标温度 `75C`。
  - 再短按回到 1 档。
  - 长按 `S1` 关机。
- `HOT-TOP` 发热丝控制：
  - 使用 `NTC1` 温度反馈。
  - 采用简单回差控制，避免临界点抖动频繁启停。

## 目录结构

```text
lash curler/
├── FMDIDE_Project/
│   ├── LashCurler_FT61FC6X.prj
│   ├── LashCurler_FT61FC6X.ini
│   ├── open_fmdide_project.bat
│   ├── syscfg.h
│   ├── board_config.h
│   ├── ft61_board.h
│   ├── ft61fc65a_regs.h
│   ├── lash_curler_app.h
│   ├── main.c
│   ├── ft61_board.c
│   └── lash_curler_app.c
└── README.md
```

## 文件说明

- `FMDIDE_Project/LashCurler_FT61FC6X.prj`
  - FMDIDE 原生工程文件。
  - 直接用于在 FMDIDE 中打开项目。
- `FMDIDE_Project/LashCurler_FT61FC6X.ini`
  - FMDIDE 工程配置文件。
- `FMDIDE_Project/open_fmdide_project.bat`
  - 一键调用本机 FMDIDE 打开工程。
- `FMDIDE_Project/lash_curler_app.c`
  - 主状态机。
  - 管理充电显示、开关机、档位切换、模式颜色和加热控制。
- `FMDIDE_Project/board_config.h`
  - 集中定义功能参数和从原理图提取出的 FT61 引脚映射。
- `FMDIDE_Project/ft61fc65a_regs.h`
  - 官方寄存器头文件的工程适配层。
  - 不再自定义假地址，统一走 `FT61FC6X.h` 官方 SFR 名称。
- `FMDIDE_Project/ft61_board.c`
  - 板级初始化、Timer0 节拍、ADC 采样、充电状态读取、加热控制入口。
- `FMDIDE_Project/project_types.h`
  - 按官方示例风格定义 `uchar / uint / ulong / bool_t` 基本类型。

## 当前控制逻辑

### 充电显示

- 当 `FT61_Board_GetChargeState()` 返回 `CHARGE_STATE_ACTIVE` 时：
  - 三颗 LED 按 `LED1 -> LED2 -> LED3` 的蓝灯顺序跑马。
- 当返回 `CHARGE_STATE_FULL` 时：
  - 三颗 LED 蓝灯常亮。
- 充电期间禁止加热，并强制保持关机显示逻辑。

### 开机模式

- `MODE_SELECT_GREEN` 对应 `KEY2` 接地。
- `MODE_SELECT_BLUE` 对应 `KEY3` 接地。
- 关机时长按 `S1`：
  - 若检测到 `KEY2` 接地，则进入绿灯模式。
  - 若检测到 `KEY3` 接地，则进入蓝灯模式。

### 温控

- 1 档：`55C`
- 2 档：`65C`
- 3 档：`75C`
- 当前采用回差控制：
  - 温度高于目标温度 `+2C`，关闭加热。
  - 温度低于目标温度 `-2C`，打开加热。

## 需要你后续适配的内容

以下内容仍需要你按实际板子继续校准：

- `FMDIDE_Project/ft61fc65a_regs.h`
  - 如后续需要，可继续补更多工程级寄存器辅助宏。
- `FT61_Board_ReadPowerKeyPressed()`
  - 读取 `S1(KEY1)` 按键状态。
- `FT61_Board_ReadModeSelect()`
  - 判断 `KEY2` 或 `KEY3` 是否接地。
- `FT61_Board_GetChargeState()`
  - 判断是否充电中、是否充满。
- `FT61_Board_ReadTemperatureC()`
  - 当前已接入 `NTC1(AN4/PB5)` ADC 采样，但温度阈值仍是演示值，需要按实测校准。
- `FT61_Board_SetHeaterEnabled()`
  - 控制 `HOT1(HOT-TOP)` 驱动。
- `FT61_Board_SetLed()`
  - 控制 `LED1/LED2/LED3`。
- `FT61_Board_GetTickMs()`
  - 现在已改为 `Timer0` 中断累加节拍。

## 原理图对接建议

当前已从原理图中确认出以下关键映射：

- `KEY2` -> `PC7` -> `U2 pin4`
- `KEY3` -> `PA1` -> `U2 pin5`
- `S1(KEY1)` -> `PA2` -> `U2 pin6`
- `CH` -> `PA3` -> `U2 pin8`
- `CHRG` -> `PB2` -> `U2 pin10`
- `HOT1` -> `PB4` -> `U2 pin13`
- `NTC1` -> `PB5/AN4` -> `U2 pin14`
- `LED3` -> `PC1` -> `U2 pin18`
- `LED2` -> `PC2` -> `U2 pin19`
- `LED1` -> `PC3` -> `U2 pin20`

原理图文件为：

- `E:\ProjectTemp\睫毛夹资料\PH2580-MAIN_60625.SchDoc`

本次已经直接利用你提供的 PDF 原理图完成了上述映射，但 `LED 蓝/绿切换方式` 和 `CH/CHRG 极性` 仍建议结合 PCB 或充电芯片型号再确认。

## 建议下一步

1. 确认 `CHRG/CH` 有效电平。
2. 确认 `LED1/2/3` 蓝绿双色驱动方式。
3. 校准 `NTC1` 的 ADC 温度换算阈值或查表。
4. 我继续帮你补：
   - 真实 GPIO/ADC/Timer 初始化
   - NTC 查表或公式换算
   - LED 双色驱动逻辑
   - 更贴近 FT IDE 的工程文件
   - 可编译下载版本
