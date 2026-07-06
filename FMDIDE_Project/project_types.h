#ifndef PROJECT_TYPES_H
#define PROJECT_TYPES_H

/* 8 位无符号整数，保持与 FT61 官方示例的类型风格一致。 */
typedef unsigned char uchar;

/* 16 位无符号整数，用于 ADC 数据和计数变量。 */
typedef unsigned int uint;

/* 32 位无符号整数，用于软件时基累计。 */
typedef unsigned long ulong;

/* FMDIDE C 环境下使用的简单布尔类型。 */
typedef unsigned char bool_t;

#define TRUE    1U
#define FALSE   0U

#endif /* 类型定义头文件结束 */
