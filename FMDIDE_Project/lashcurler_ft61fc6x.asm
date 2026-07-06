//Deviec:FT61FC6X
//-----------------------Variable---------------------------------
		_g_systemTickMs		EQU		20H
		_g_ntcTopRawAdc		EQU		79H
		_g_ntcBottomRawAdc		EQU		24H
		_g_lashCurlerApp.state		EQU		26H
		_g_lashCurlerApp.mode		EQU		27H
		_g_lashCurlerApp.level		EQU		28H
		_g_lashCurlerApp.lastTaskMs		EQU		29H
		_g_lashCurlerApp.marqueeLastMs		EQU		2DH
		_g_lashCurlerApp.marqueeIndex		EQU		31H
		_g_lashCurlerApp.powerKey		EQU		32H
		_g_lashCurlerApp		EQU		26H
//		LashCurlerApp_Task@nowMs		EQU		4FH
//		App_RunStateMachine@modeSelect		EQU		4AH
//		App_RunStateMachine@chargeState		EQU		49H
//		App_RunStateMachine@nowMs		EQU		45H
//		App_UpdatePowerKey@powerKey.stablePressed		EQU		77H
//		App_UpdatePowerKey@powerKey.debounceTicks		EQU		78H
//		App_UpdatePowerKey@powerKey.pressStartMs		EQU		79H
//		App_UpdatePowerKey@powerKey.longPressReported		EQU		7DH
//		App_UpdatePowerKey@powerKey.shortPressEvent		EQU		7EH
//		App_UpdatePowerKey@powerKey.longPressEvent		EQU		7FH
//		App_UpdatePowerKey@powerKey		EQU		77H
//		App_UpdatePowerKey@rawPressed		EQU		76H
//		App_UpdatePowerKey@nowMs		EQU		72H
//		App_UpdateHeating@targetTempC		EQU		41H
//		App_UpdateHeating@currentBottomTempC		EQU		40H
//		App_UpdateHeating@currentTopTempC		EQU		3FH
//		FT61_Board_GetAdcData@adcChannel		EQU		75H
//		FT61_Board_GetAdcData@adcControlValue		EQU		76H
//		FT61_Board_GetAdcData@adcChannel		EQU		75H
//		FT61_Board_GetAdcData@adcChannel		EQU		75H
//		FT61_Board_ConvertNtcToTempC@adcValue		EQU		72H
//		App_ShowHeatLevel@mode		EQU		3BH
//		App_ShowHeatLevel@ledIndex		EQU		3DH
//		App_ShowHeatLevel@ledColor		EQU		3CH
//		App_ShowHeatLevel@mode		EQU		3BH
//		App_ShowHeatLevel@level		EQU		78H
//		App_ShowHeatLevel@mode		EQU		3BH
//		App_GetModeColor@mode		EQU		72H
//		App_GetModeColor@mode		EQU		72H
//		App_GetModeColor@mode		EQU		72H
//		App_ShowChargeState@chargeState		EQU		43H
//		App_ShowChargeState@ledIndex		EQU		44H
//		App_ShowChargeState@chargeState		EQU		43H
//		App_ShowChargeState@nowMs		EQU		3BH
//		App_ShowChargeState@chargeState		EQU		43H
//		App_PowerOn@mode		EQU		72H
//		App_PowerOn@mode		EQU		72H
//		App_PowerOn@mode		EQU		72H
//		App_SetAllLedsOff@ledIndex		EQU		78H
//		FT61_Board_SetLed@ledIndex		EQU		77H
//		FT61_Board_SetLed@ledIndex		EQU		77H
//		FT61_Board_SetLed@color		EQU		76H
//		FT61_Board_SetLed@ledIndex		EQU		77H
//		FT61_Board_SetDualColorLed@greenEnabled		EQU		75H
//		FT61_Board_SetDualColorLed@greenEnabled		EQU		75H
//		FT61_Board_SetDualColorLed@blueEnabled		EQU		73H
//		FT61_Board_SetDualColorLed@ledIndex		EQU		74H
//		FT61_Board_SetDualColorLed@greenEnabled		EQU		75H
//		FT61_SetLed3GreenState@enabled		EQU		72H
//		FT61_SetLed3GreenState@enabled		EQU		72H
//		FT61_SetLed3GreenState@enabled		EQU		72H
//		FT61_SetLed3BlueState@enabled		EQU		72H
//		FT61_SetLed3BlueState@enabled		EQU		72H
//		FT61_SetLed3BlueState@enabled		EQU		72H
//		FT61_SetLed2GreenState@enabled		EQU		72H
//		FT61_SetLed2GreenState@enabled		EQU		72H
//		FT61_SetLed2GreenState@enabled		EQU		72H
//		FT61_SetLed2BlueState@enabled		EQU		72H
//		FT61_SetLed2BlueState@enabled		EQU		72H
//		FT61_SetLed2BlueState@enabled		EQU		72H
//		FT61_SetLed1GreenState@enabled		EQU		72H
//		FT61_SetLed1GreenState@enabled		EQU		72H
//		FT61_SetLed1GreenState@enabled		EQU		72H
//		FT61_SetLed1BlueState@enabled		EQU		72H
//		FT61_SetLed1BlueState@enabled		EQU		72H
//		FT61_SetLed1BlueState@enabled		EQU		72H
//		FT61_Board_SetTopHeaterEnabled@enabled		EQU		72H
//		FT61_Board_SetTopHeaterEnabled@enabled		EQU		72H
//		FT61_Board_SetTopHeaterEnabled@enabled		EQU		72H
//		FT61_Board_SetBottomHeaterEnabled@enabled		EQU		72H
//		FT61_Board_SetBottomHeaterEnabled@enabled		EQU		72H
//		FT61_Board_SetBottomHeaterEnabled@enabled		EQU		72H
//		FT61_Board_DelayMs@timeMs		EQU		72H
//		FT61_Board_DelayMs@j		EQU		74H
//		FT61_Board_DelayMs@i		EQU		73H
//		FT61_Board_DelayMs@timeMs		EQU		72H
//		FT61_Board_DelayMs@timeMs		EQU		72H
//-----------------------Variable END---------------------------------

		BCR 	PCLATH,4 		//0000 	120A
		BCR 	PCLATH,3 		//0001 	118A
		LJUMP 	0CH 			//0002 	380C
		ORG		0004H
		STR 	7EH 			//0004 	01FE
		SWAPR 	STATUS,0 		//0005 	0703
		STR 	70H 			//0006 	01F0
		LDR 	PCLATH,0 		//0007 	080A
		STR 	71H 			//0008 	01F1
		BCR 	PCLATH,4 		//0009 	120A
		BCR 	PCLATH,3 		//000A 	118A
		LJUMP 	402H 			//000B 	3C02
		BCR 	PCLATH,4 		//000C 	120A
		BCR 	PCLATH,3 		//000D 	118A
		LJUMP 	0FH 			//000E 	380F
		LDWI 	20H 			//000F 	2A20
		CLRR 	79H 			//0010 	0179
		CLRR 	7AH 			//0011 	017A
		BCR 	STATUS,7 		//0012 	1383
		STR 	FSR 			//0013 	0184
		LDWI 	3BH 			//0014 	2A3B
		BCR 	PCLATH,4 		//0015 	120A
		BCR 	PCLATH,3 		//0016 	118A
		LCALL 	424H 			//0017 	3424
		CLRR 	STATUS 			//0018 	0103
		BCR 	PCLATH,4 		//0019 	120A
		BCR 	PCLATH,3 		//001A 	118A
		LJUMP 	3E0H 			//001B 	3BE0

		//;lash_curler_app.c: 267: g_lashCurlerApp.state = APP_STATE_OFF;
		BCR 	STATUS,5 		//001C 	1283
		BCR 	STATUS,6 		//001D 	1303
		LDWI 	29H 			//001E 	2A29
		CLRR 	26H 			//001F 	0126

		//;lash_curler_app.c: 268: g_lashCurlerApp.mode = MODE_SELECT_NONE;
		CLRR 	27H 			//0020 	0127

		//;lash_curler_app.c: 269: g_lashCurlerApp.level = HEAT_LEVEL_1;
		CLRR 	28H 			//0021 	0128

		//;lash_curler_app.c: 270: g_lashCurlerApp.lastTaskMs = 0;
		STR 	FSR 			//0022 	0184
		LDWI 	2DH 			//0023 	2A2D
		BCR 	STATUS,7 		//0024 	1383
		CLRR 	INDF 			//0025 	0100
		INCR	FSR,1 			//0026 	0984
		CLRR 	INDF 			//0027 	0100
		INCR	FSR,1 			//0028 	0984
		CLRR 	INDF 			//0029 	0100
		INCR	FSR,1 			//002A 	0984
		CLRR 	INDF 			//002B 	0100

		//;lash_curler_app.c: 271: g_lashCurlerApp.marqueeLastMs = 0;
		STR 	FSR 			//002C 	0184
		LDWI 	34H 			//002D 	2A34
		CLRR 	INDF 			//002E 	0100
		INCR	FSR,1 			//002F 	0984
		CLRR 	INDF 			//0030 	0100
		INCR	FSR,1 			//0031 	0984
		CLRR 	INDF 			//0032 	0100
		INCR	FSR,1 			//0033 	0984
		CLRR 	INDF 			//0034 	0100

		//;lash_curler_app.c: 272: g_lashCurlerApp.marqueeIndex = 0;
		CLRR 	31H 			//0035 	0131

		//;lash_curler_app.c: 273: g_lashCurlerApp.powerKey.stablePressed = 0U;
		CLRR 	32H 			//0036 	0132

		//;lash_curler_app.c: 274: g_lashCurlerApp.powerKey.debounceTicks = 0;
		CLRR 	33H 			//0037 	0133

		//;lash_curler_app.c: 275: g_lashCurlerApp.powerKey.pressStartMs = 0;
		STR 	FSR 			//0038 	0184
		CLRR 	INDF 			//0039 	0100
		INCR	FSR,1 			//003A 	0984
		CLRR 	INDF 			//003B 	0100
		INCR	FSR,1 			//003C 	0984
		CLRR 	INDF 			//003D 	0100
		INCR	FSR,1 			//003E 	0984
		CLRR 	INDF 			//003F 	0100

		//;lash_curler_app.c: 276: g_lashCurlerApp.powerKey.longPressReported = 0U;
		CLRR 	38H 			//0040 	0138

		//;lash_curler_app.c: 277: g_lashCurlerApp.powerKey.shortPressEvent = 0U;
		CLRR 	39H 			//0041 	0139

		//;lash_curler_app.c: 278: g_lashCurlerApp.powerKey.longPressEvent = 0U;
		CLRR 	3AH 			//0042 	013A

		//;lash_curler_app.c: 279: App_PowerOff();
		LJUMP 	93H 			//0043 	3893

		//;lash_curler_app.c: 285: ulong nowMs;
		//;lash_curler_app.c: 287: nowMs = FT61_Board_GetTickMs();
		LCALL 	88H 			//0044 	3088
		BCR 	PCLATH,4 		//0045 	120A
		BCR 	PCLATH,3 		//0046 	118A
		LDR 	75H,0 			//0047 	0875
		STR 	52H 			//0048 	01D2
		LDR 	74H,0 			//0049 	0874
		STR 	51H 			//004A 	01D1
		LDR 	73H,0 			//004B 	0873
		STR 	50H 			//004C 	01D0
		LDR 	72H,0 			//004D 	0872
		STR 	4FH 			//004E 	01CF

		//;lash_curler_app.c: 288: if ((nowMs - g_lashCurlerApp.lastTaskMs) < 10UL) {
		LDR 	29H,0 			//004F 	0829
		SUBWR 	4FH,0 			//0050 	0C4F
		STR 	4BH 			//0051 	01CB
		LDR 	50H,0 			//0052 	0850
		STR 	4CH 			//0053 	01CC
		LDR 	2AH,0 			//0054 	082A
		BTSS 	STATUS,0 		//0055 	1C03
		INCRSZ 	2AH,0 		//0056 	0A2A
		SUBWR 	4CH,1 			//0057 	0CCC
		BCR 	STATUS,5 		//0058 	1283
		BCR 	STATUS,6 		//0059 	1303
		LDR 	51H,0 			//005A 	0851
		STR 	4DH 			//005B 	01CD
		LDR 	2BH,0 			//005C 	082B
		BTSS 	STATUS,0 		//005D 	1C03
		INCRSZ 	2BH,0 		//005E 	0A2B
		SUBWR 	4DH,1 			//005F 	0CCD
		BCR 	STATUS,5 		//0060 	1283
		BCR 	STATUS,6 		//0061 	1303
		LDR 	52H,0 			//0062 	0852
		STR 	4EH 			//0063 	01CE
		LDR 	2CH,0 			//0064 	082C
		BTSS 	STATUS,0 		//0065 	1C03
		INCRSZ 	2CH,0 		//0066 	0A2C
		SUBWR 	4EH,1 			//0067 	0CCE
		BCR 	STATUS,5 		//0068 	1283
		BCR 	STATUS,6 		//0069 	1303
		LDR 	4EH,0 			//006A 	084E
		BTSS 	STATUS,2 		//006B 	1D03
		LJUMP 	77H 			//006C 	3877
		LDR 	4DH,0 			//006D 	084D
		BTSS 	STATUS,2 		//006E 	1D03
		LJUMP 	77H 			//006F 	3877
		LDR 	4CH,0 			//0070 	084C
		BTSS 	STATUS,2 		//0071 	1D03
		LJUMP 	77H 			//0072 	3877
		LDWI 	AH 			//0073 	2A0A
		SUBWR 	4BH,0 			//0074 	0C4B
		BTSS 	STATUS,0 		//0075 	1C03
		RET		 					//0076 	0004

		//;lash_curler_app.c: 290: }
		//;lash_curler_app.c: 292: g_lashCurlerApp.lastTaskMs = nowMs;
		LDR 	52H,0 			//0077 	0852
		STR 	2CH 			//0078 	01AC
		LDR 	51H,0 			//0079 	0851
		STR 	2BH 			//007A 	01AB
		LDR 	50H,0 			//007B 	0850
		STR 	2AH 			//007C 	01AA
		LDR 	4FH,0 			//007D 	084F
		STR 	29H 			//007E 	01A9

		//;lash_curler_app.c: 293: App_RunStateMachine(nowMs);
		LDR 	52H,0 			//007F 	0852
		STR 	48H 			//0080 	01C8
		LDR 	51H,0 			//0081 	0851
		STR 	47H 			//0082 	01C7
		LDR 	50H,0 			//0083 	0850
		STR 	46H 			//0084 	01C6
		LDR 	4FH,0 			//0085 	084F
		STR 	45H 			//0086 	01C5
		LJUMP 	BBH 			//0087 	38BB

		//;ft61_board.c: 191: return g_systemTickMs;
		BCR 	STATUS,5 		//0088 	1283
		BCR 	STATUS,6 		//0089 	1303
		LDR 	23H,0 			//008A 	0823
		STR 	75H 			//008B 	01F5
		LDR 	22H,0 			//008C 	0822
		STR 	74H 			//008D 	01F4
		LDR 	21H,0 			//008E 	0821
		STR 	73H 			//008F 	01F3
		LDR 	20H,0 			//0090 	0820
		STR 	72H 			//0091 	01F2
		RET		 					//0092 	0004

		//;lash_curler_app.c: 164: g_lashCurlerApp.state = APP_STATE_OFF;
		CLRR 	26H 			//0093 	0126

		//;lash_curler_app.c: 165: g_lashCurlerApp.mode = MODE_SELECT_NONE;
		CLRR 	27H 			//0094 	0127

		//;lash_curler_app.c: 166: g_lashCurlerApp.level = HEAT_LEVEL_1;
		CLRR 	28H 			//0095 	0128

		//;lash_curler_app.c: 167: App_SetAllHeatersOff();
		LCALL 	10DH 			//0096 	310D
		BCR 	PCLATH,4 		//0097 	120A
		BCR 	PCLATH,3 		//0098 	118A

		//;lash_curler_app.c: 168: App_SetAllLedsOff();
		LJUMP 	113H 			//0099 	3913
		STR 	3BH 			//009A 	01BB

		//;lash_curler_app.c: 69: uchar ledIndex;
		//;lash_curler_app.c: 70: LedColor_t ledColor;
		//;lash_curler_app.c: 72: ledColor = App_GetModeColor(mode);
		LCALL 	B2H 			//009B 	30B2
		BCR 	PCLATH,4 		//009C 	120A
		BCR 	PCLATH,3 		//009D 	118A
		STR 	3CH 			//009E 	01BC

		//;lash_curler_app.c: 74: for (ledIndex = 0; ledIndex < 3U; ledIndex++) {
		CLRR 	3DH 			//009F 	013D

		//;lash_curler_app.c: 75: if (ledIndex <= (uchar)level) {
		LDR 	3DH,0 			//00A0 	083D
		SUBWR 	78H,0 			//00A1 	0C78
		BTSS 	STATUS,0 		//00A2 	1C03
		LJUMP 	A7H 			//00A3 	38A7

		//;lash_curler_app.c: 76: FT61_Board_SetLed(ledIndex, ledColor);
		LDR 	3CH,0 			//00A4 	083C
		STR 	76H 			//00A5 	01F6
		LJUMP 	A8H 			//00A6 	38A8

		//;lash_curler_app.c: 77: } else {
		//;lash_curler_app.c: 78: FT61_Board_SetLed(ledIndex, LED_COLOR_OFF);
		CLRR 	76H 			//00A7 	0176
		LDR 	3DH,0 			//00A8 	083D
		LCALL 	17BH 			//00A9 	317B
		BCR 	PCLATH,4 		//00AA 	120A
		BCR 	PCLATH,3 		//00AB 	118A
		LDWI 	3H 			//00AC 	2A03
		INCR	3DH,1 			//00AD 	09BD
		SUBWR 	3DH,0 			//00AE 	0C3D
		BTSC 	STATUS,0 		//00AF 	1403
		RET		 					//00B0 	0004
		LJUMP 	A0H 			//00B1 	38A0
		STR 	72H 			//00B2 	01F2

		//;lash_curler_app.c: 45: if (mode == MODE_SELECT_GREEN) {
		DECRSZ 	72H,0 		//00B3 	0E72
		LJUMP 	B6H 			//00B4 	38B6

		//;lash_curler_app.c: 46: return LED_COLOR_GREEN;
		RETW 	1H 			//00B5 	2101

		//;lash_curler_app.c: 47: }
		//;lash_curler_app.c: 49: if (mode == MODE_SELECT_BLUE) {
		LDWI 	2H 			//00B6 	2A02
		XORWR 	72H,0 			//00B7 	0472
		BTSC 	STATUS,2 		//00B8 	1503

		//;lash_curler_app.c: 50: return LED_COLOR_BLUE;
		RETW 	2H 			//00B9 	2102

		//;lash_curler_app.c: 51: }
		//;lash_curler_app.c: 53: return LED_COLOR_OFF;
		RETW 	0H 			//00BA 	2100

		//;lash_curler_app.c: 217: ChargeState_t chargeState;
		//;lash_curler_app.c: 218: ModeSelect_t modeSelect;
		//;lash_curler_app.c: 220: chargeState = FT61_Board_GetChargeState();
		LCALL 	348H 			//00BB 	3348
		BCR 	PCLATH,4 		//00BC 	120A
		BCR 	PCLATH,3 		//00BD 	118A
		STR 	49H 			//00BE 	01C9

		//;lash_curler_app.c: 221: modeSelect = FT61_Board_ReadModeSelect();
		LCALL 	34DH 			//00BF 	334D
		BCR 	PCLATH,4 		//00C0 	120A
		BCR 	PCLATH,3 		//00C1 	118A
		STR 	4AH 			//00C2 	01CA

		//;lash_curler_app.c: 222: App_UpdatePowerKey(nowMs);
		LDR 	48H,0 			//00C3 	0848
		STR 	75H 			//00C4 	01F5
		LDR 	47H,0 			//00C5 	0847
		STR 	74H 			//00C6 	01F4
		LDR 	46H,0 			//00C7 	0846
		STR 	73H 			//00C8 	01F3
		LDR 	45H,0 			//00C9 	0845
		STR 	72H 			//00CA 	01F2
		LCALL 	2B6H 			//00CB 	32B6
		BCR 	PCLATH,4 		//00CC 	120A
		BCR 	PCLATH,3 		//00CD 	118A

		//;lash_curler_app.c: 224: if (chargeState != CHARGE_STATE_IDLE) {
		LDR 	49H,0 			//00CE 	0849
		BTSC 	STATUS,2 		//00CF 	1503
		LJUMP 	E1H 			//00D0 	38E1

		//;lash_curler_app.c: 225: App_SetAllHeatersOff();
		LCALL 	10DH 			//00D1 	310D
		BCR 	PCLATH,4 		//00D2 	120A
		BCR 	PCLATH,3 		//00D3 	118A

		//;lash_curler_app.c: 226: g_lashCurlerApp.state = APP_STATE_OFF;
		CLRR 	26H 			//00D4 	0126

		//;lash_curler_app.c: 227: g_lashCurlerApp.mode = MODE_SELECT_NONE;
		CLRR 	27H 			//00D5 	0127

		//;lash_curler_app.c: 228: g_lashCurlerApp.level = HEAT_LEVEL_1;
		CLRR 	28H 			//00D6 	0128

		//;lash_curler_app.c: 229: App_ShowChargeState(chargeState, nowMs);
		LDR 	48H,0 			//00D7 	0848
		STR 	3EH 			//00D8 	01BE
		LDR 	47H,0 			//00D9 	0847
		STR 	3DH 			//00DA 	01BD
		LDR 	46H,0 			//00DB 	0846
		STR 	3CH 			//00DC 	01BC
		LDR 	45H,0 			//00DD 	0845
		STR 	3BH 			//00DE 	01BB
		LDR 	49H,0 			//00DF 	0849
		LJUMP 	11FH 			//00E0 	391F

		//;lash_curler_app.c: 231: }
		//;lash_curler_app.c: 233: if (g_lashCurlerApp.state == APP_STATE_OFF) {
		LDR 	26H,0 			//00E1 	0826
		BTSS 	STATUS,2 		//00E2 	1D03
		LJUMP 	F5H 			//00E3 	38F5

		//;lash_curler_app.c: 234: App_SetAllHeatersOff();
		LCALL 	10DH 			//00E4 	310D
		BCR 	PCLATH,4 		//00E5 	120A
		BCR 	PCLATH,3 		//00E6 	118A

		//;lash_curler_app.c: 235: App_SetAllLedsOff();
		LCALL 	113H 			//00E7 	3113
		BCR 	PCLATH,4 		//00E8 	120A
		BCR 	PCLATH,3 		//00E9 	118A

		//;lash_curler_app.c: 237: if (g_lashCurlerApp.powerKey.longPressEvent == 1U) {
		DECRSZ 	3AH,0 		//00EA 	0E3A
		RET		 					//00EB 	0004

		//;lash_curler_app.c: 238: if ((modeSelect == MODE_SELECT_GREEN) || (modeSelect == MODE_SE
		//+                          LECT_BLUE)) {
		DECR 	4AH,0 			//00EC 	0D4A
		BTSC 	STATUS,2 		//00ED 	1503
		LJUMP 	F3H 			//00EE 	38F3
		LDWI 	2H 			//00EF 	2A02
		XORWR 	4AH,0 			//00F0 	044A
		BTSS 	STATUS,2 		//00F1 	1D03
		RET		 					//00F2 	0004

		//;lash_curler_app.c: 239: App_PowerOn(modeSelect);
		LDR 	4AH,0 			//00F3 	084A
		LJUMP 	37EH 			//00F4 	3B7E

		//;lash_curler_app.c: 243: }
		//;lash_curler_app.c: 245: if (g_lashCurlerApp.powerKey.longPressEvent == 1U) {
		DECRSZ 	3AH,0 		//00F5 	0E3A
		LJUMP 	F8H 			//00F6 	38F8

		//;lash_curler_app.c: 246: App_PowerOff();
		LJUMP 	93H 			//00F7 	3893

		//;lash_curler_app.c: 248: }
		//;lash_curler_app.c: 250: if (g_lashCurlerApp.powerKey.shortPressEvent == 1U) {
		DECRSZ 	39H,0 		//00F8 	0E39
		LJUMP 	FDH 			//00F9 	38FD

		//;lash_curler_app.c: 251: App_CycleHeatLevel();
		LCALL 	203H 			//00FA 	3203
		BCR 	PCLATH,4 		//00FB 	120A
		BCR 	PCLATH,3 		//00FC 	118A

		//;lash_curler_app.c: 252: }
		//;lash_curler_app.c: 254: if ((modeSelect != MODE_SELECT_GREEN) && (modeSelect != MODE_SE
		//+                          LECT_BLUE)) {
		DECR 	4AH,0 			//00FD 	0D4A
		BTSC 	STATUS,2 		//00FE 	1503
		LJUMP 	104H 			//00FF 	3904
		LDWI 	2H 			//0100 	2A02
		XORWR 	4AH,0 			//0101 	044A
		BTSS 	STATUS,2 		//0102 	1D03
		LJUMP 	F7H 			//0103 	38F7

		//;lash_curler_app.c: 257: }
		//;lash_curler_app.c: 259: g_lashCurlerApp.mode = modeSelect;
		LDR 	4AH,0 			//0104 	084A
		STR 	27H 			//0105 	01A7

		//;lash_curler_app.c: 260: App_UpdateHeating();
		LCALL 	218H 			//0106 	3218
		BCR 	PCLATH,4 		//0107 	120A
		BCR 	PCLATH,3 		//0108 	118A

		//;lash_curler_app.c: 261: App_ShowHeatLevel(g_lashCurlerApp.mode, g_lashCurlerApp.level);
		LDR 	28H,0 			//0109 	0828
		STR 	78H 			//010A 	01F8
		LDR 	27H,0 			//010B 	0827
		LJUMP 	9AH 			//010C 	389A

		//;lash_curler_app.c: 38: FT61_Board_SetTopHeaterEnabled(0U);
		LDWI 	0H 			//010D 	2A00
		LCALL 	1F8H 			//010E 	31F8
		BCR 	PCLATH,4 		//010F 	120A
		BCR 	PCLATH,3 		//0110 	118A

		//;lash_curler_app.c: 39: FT61_Board_SetBottomHeaterEnabled(0U);
		LDWI 	0H 			//0111 	2A00
		LJUMP 	259H 			//0112 	3A59

		//;lash_curler_app.c: 59: uchar ledIndex;
		//;lash_curler_app.c: 61: for (ledIndex = 0; ledIndex < 3U; ledIndex++) {
		CLRR 	78H 			//0113 	0178

		//;lash_curler_app.c: 62: FT61_Board_SetLed(ledIndex, LED_COLOR_OFF);
		CLRR 	76H 			//0114 	0176
		LDR 	78H,0 			//0115 	0878
		LCALL 	17BH 			//0116 	317B
		BCR 	PCLATH,4 		//0117 	120A
		BCR 	PCLATH,3 		//0118 	118A
		LDWI 	3H 			//0119 	2A03
		INCR	78H,1 			//011A 	09F8
		SUBWR 	78H,0 			//011B 	0C78
		BTSC 	STATUS,0 		//011C 	1403
		RET		 					//011D 	0004
		LJUMP 	114H 			//011E 	3914
		STR 	43H 			//011F 	01C3

		//;lash_curler_app.c: 86: uchar ledIndex;
		//;lash_curler_app.c: 88: if (chargeState == CHARGE_STATE_FULL) {
		XORWI 	2H 			//0120 	2602
		BTSS 	STATUS,2 		//0121 	1D03
		LJUMP 	130H 			//0122 	3930

		//;lash_curler_app.c: 89: for (ledIndex = 0; ledIndex < 3U; ledIndex++) {
		CLRR 	44H 			//0123 	0144

		//;lash_curler_app.c: 90: FT61_Board_SetLed(ledIndex, LED_COLOR_BLUE);
		LDWI 	2H 			//0124 	2A02
		STR 	76H 			//0125 	01F6
		LDR 	44H,0 			//0126 	0844
		LCALL 	17BH 			//0127 	317B
		BCR 	PCLATH,4 		//0128 	120A
		BCR 	PCLATH,3 		//0129 	118A
		LDWI 	3H 			//012A 	2A03
		INCR	44H,1 			//012B 	09C4
		SUBWR 	44H,0 			//012C 	0C44
		BTSC 	STATUS,0 		//012D 	1403
		RET		 					//012E 	0004
		LJUMP 	124H 			//012F 	3924

		//;lash_curler_app.c: 93: }
		//;lash_curler_app.c: 95: if (chargeState == CHARGE_STATE_ACTIVE) {
		DECRSZ 	43H,0 		//0130 	0E43
		LJUMP 	17AH 			//0131 	397A

		//;lash_curler_app.c: 96: if ((nowMs - g_lashCurlerApp.marqueeLastMs) >= 200UL) {
		LDR 	2DH,0 			//0132 	082D
		SUBWR 	3BH,0 			//0133 	0C3B
		STR 	3FH 			//0134 	01BF
		LDR 	3CH,0 			//0135 	083C
		STR 	40H 			//0136 	01C0
		LDR 	2EH,0 			//0137 	082E
		BTSS 	STATUS,0 		//0138 	1C03
		INCRSZ 	2EH,0 		//0139 	0A2E
		SUBWR 	40H,1 			//013A 	0CC0
		BCR 	STATUS,5 		//013B 	1283
		BCR 	STATUS,6 		//013C 	1303
		LDR 	3DH,0 			//013D 	083D
		STR 	41H 			//013E 	01C1
		LDR 	2FH,0 			//013F 	082F
		BTSS 	STATUS,0 		//0140 	1C03
		INCRSZ 	2FH,0 		//0141 	0A2F
		SUBWR 	41H,1 			//0142 	0CC1
		BCR 	STATUS,5 		//0143 	1283
		BCR 	STATUS,6 		//0144 	1303
		LDR 	3EH,0 			//0145 	083E
		STR 	42H 			//0146 	01C2
		LDR 	30H,0 			//0147 	0830
		BTSS 	STATUS,0 		//0148 	1C03
		INCRSZ 	30H,0 		//0149 	0A30
		SUBWR 	42H,1 			//014A 	0CC2
		BCR 	STATUS,5 		//014B 	1283
		BCR 	STATUS,6 		//014C 	1303
		LDR 	42H,0 			//014D 	0842
		BTSS 	STATUS,2 		//014E 	1D03
		LJUMP 	15AH 			//014F 	395A
		LDR 	41H,0 			//0150 	0841
		BTSS 	STATUS,2 		//0151 	1D03
		LJUMP 	15AH 			//0152 	395A
		LDR 	40H,0 			//0153 	0840
		BTSS 	STATUS,2 		//0154 	1D03
		LJUMP 	15AH 			//0155 	395A
		LDWI 	C8H 			//0156 	2AC8
		SUBWR 	3FH,0 			//0157 	0C3F
		BTSS 	STATUS,0 		//0158 	1C03
		LJUMP 	167H 			//0159 	3967

		//;lash_curler_app.c: 97: g_lashCurlerApp.marqueeLastMs = nowMs;
		LDR 	3EH,0 			//015A 	083E
		STR 	30H 			//015B 	01B0
		LDR 	3DH,0 			//015C 	083D
		STR 	2FH 			//015D 	01AF
		LDR 	3CH,0 			//015E 	083C
		STR 	2EH 			//015F 	01AE
		LDR 	3BH,0 			//0160 	083B
		STR 	2DH 			//0161 	01AD
		LDWI 	3H 			//0162 	2A03

		//;lash_curler_app.c: 98: g_lashCurlerApp.marqueeIndex++;
		INCR	31H,1 			//0163 	09B1

		//;lash_curler_app.c: 99: if (g_lashCurlerApp.marqueeIndex >= 3U) {
		SUBWR 	31H,0 			//0164 	0C31
		BTSC 	STATUS,0 		//0165 	1403

		//;lash_curler_app.c: 100: g_lashCurlerApp.marqueeIndex = 0;
		CLRR 	31H 			//0166 	0131

		//;lash_curler_app.c: 101: }
		//;lash_curler_app.c: 102: }
		//;lash_curler_app.c: 104: for (ledIndex = 0; ledIndex < 3U; ledIndex++) {
		CLRR 	44H 			//0167 	0144

		//;lash_curler_app.c: 105: if (ledIndex == g_lashCurlerApp.marqueeIndex) {
		LDR 	31H,0 			//0168 	0831
		XORWR 	44H,0 			//0169 	0444
		BTSS 	STATUS,2 		//016A 	1D03
		LJUMP 	16FH 			//016B 	396F

		//;lash_curler_app.c: 106: FT61_Board_SetLed(ledIndex, LED_COLOR_BLUE);
		LDWI 	2H 			//016C 	2A02
		STR 	76H 			//016D 	01F6
		LJUMP 	170H 			//016E 	3970

		//;lash_curler_app.c: 107: } else {
		//;lash_curler_app.c: 108: FT61_Board_SetLed(ledIndex, LED_COLOR_OFF);
		CLRR 	76H 			//016F 	0176
		LDR 	44H,0 			//0170 	0844
		LCALL 	17BH 			//0171 	317B
		BCR 	PCLATH,4 		//0172 	120A
		BCR 	PCLATH,3 		//0173 	118A
		LDWI 	3H 			//0174 	2A03
		INCR	44H,1 			//0175 	09C4
		SUBWR 	44H,0 			//0176 	0C44
		BTSC 	STATUS,0 		//0177 	1403
		RET		 					//0178 	0004
		LJUMP 	168H 			//0179 	3968

		//;lash_curler_app.c: 112: }
		//;lash_curler_app.c: 114: App_SetAllLedsOff();
		LJUMP 	113H 			//017A 	3913
		STR 	77H 			//017B 	01F7

		//;ft61_board.c: 253: switch (ledIndex) {
		XORWI 	0H 			//017C 	2600
		BTSC 	STATUS,2 		//017D 	1503
		LJUMP 	187H 			//017E 	3987
		XORWI 	1H 			//017F 	2601
		BTSC 	STATUS,2 		//0180 	1503
		LJUMP 	199H 			//0181 	3999
		XORWI 	3H 			//0182 	2603
		BTSC 	STATUS,2 		//0183 	1503
		LJUMP 	1AEH 			//0184 	39AE
		LJUMP 	1AEH 			//0185 	39AE
		RET		 					//0186 	0004

		//;ft61_board.c: 255: if (color == LED_COLOR_GREEN) {
		DECRSZ 	76H,0 		//0187 	0E76
		LJUMP 	18DH 			//0188 	398D
		LDWI 	1H 			//0189 	2A01

		//;ft61_board.c: 256: FT61_Board_SetDualColorLed(1U, 0U, 0);
		CLRR 	73H 			//018A 	0173
		CLRR 	74H 			//018B 	0174
		LJUMP 	1C3H 			//018C 	39C3

		//;ft61_board.c: 257: } else if (color == LED_COLOR_BLUE) {
		LDWI 	2H 			//018D 	2A02
		XORWR 	76H,0 			//018E 	0476
		LDWI 	0H 			//018F 	2A00
		BTSS 	STATUS,2 		//0190 	1D03
		LJUMP 	196H 			//0191 	3996

		//;ft61_board.c: 258: FT61_Board_SetDualColorLed(0U, 1U, 0);
		CLRR 	73H 			//0192 	0173
		INCR	73H,1 			//0193 	09F3
		CLRR 	74H 			//0194 	0174
		LJUMP 	1C3H 			//0195 	39C3

		//;ft61_board.c: 259: } else {
		//;ft61_board.c: 260: FT61_Board_SetDualColorLed(0U, 0U, 0);
		CLRR 	73H 			//0196 	0173
		CLRR 	74H 			//0197 	0174
		LJUMP 	1C3H 			//0198 	39C3

		//;ft61_board.c: 265: if (color == LED_COLOR_GREEN) {
		DECRSZ 	76H,0 		//0199 	0E76
		LJUMP 	1A0H 			//019A 	39A0
		LDWI 	1H 			//019B 	2A01

		//;ft61_board.c: 266: FT61_Board_SetDualColorLed(1U, 0U, 1);
		CLRR 	73H 			//019C 	0173
		CLRR 	74H 			//019D 	0174
		INCR	74H,1 			//019E 	09F4
		LJUMP 	1C3H 			//019F 	39C3

		//;ft61_board.c: 267: } else if (color == LED_COLOR_BLUE) {
		LDWI 	2H 			//01A0 	2A02
		XORWR 	76H,0 			//01A1 	0476
		LDWI 	0H 			//01A2 	2A00
		BTSS 	STATUS,2 		//01A3 	1D03
		LJUMP 	1AAH 			//01A4 	39AA

		//;ft61_board.c: 268: FT61_Board_SetDualColorLed(0U, 1U, 1);
		CLRR 	73H 			//01A5 	0173
		INCR	73H,1 			//01A6 	09F3
		CLRR 	74H 			//01A7 	0174
		INCR	74H,1 			//01A8 	09F4
		LJUMP 	1C3H 			//01A9 	39C3

		//;ft61_board.c: 269: } else {
		//;ft61_board.c: 270: FT61_Board_SetDualColorLed(0U, 0U, 1);
		CLRR 	73H 			//01AA 	0173
		CLRR 	74H 			//01AB 	0174
		INCR	74H,1 			//01AC 	09F4
		LJUMP 	1C3H 			//01AD 	39C3

		//;ft61_board.c: 276: if (color == LED_COLOR_GREEN) {
		DECRSZ 	76H,0 		//01AE 	0E76
		LJUMP 	1B5H 			//01AF 	39B5
		LDWI 	2H 			//01B0 	2A02

		//;ft61_board.c: 277: FT61_Board_SetDualColorLed(1U, 0U, 2);
		CLRR 	73H 			//01B1 	0173
		STR 	74H 			//01B2 	01F4
		LDWI 	1H 			//01B3 	2A01
		LJUMP 	1C3H 			//01B4 	39C3

		//;ft61_board.c: 278: } else if (color == LED_COLOR_BLUE) {
		LDWI 	2H 			//01B5 	2A02
		XORWR 	76H,0 			//01B6 	0476
		LDWI 	2H 			//01B7 	2A02
		BTSS 	STATUS,2 		//01B8 	1D03
		LJUMP 	1BFH 			//01B9 	39BF

		//;ft61_board.c: 279: FT61_Board_SetDualColorLed(0U, 1U, 2);
		CLRR 	73H 			//01BA 	0173
		INCR	73H,1 			//01BB 	09F3
		STR 	74H 			//01BC 	01F4
		LDWI 	0H 			//01BD 	2A00
		LJUMP 	1C3H 			//01BE 	39C3

		//;ft61_board.c: 280: } else {
		//;ft61_board.c: 281: FT61_Board_SetDualColorLed(0U, 0U, 2);
		CLRR 	73H 			//01BF 	0173
		STR 	74H 			//01C0 	01F4
		LDWI 	0H 			//01C1 	2A00
		LJUMP 	1C3H 			//01C2 	39C3
		STR 	75H 			//01C3 	01F5

		//;ft61_board.c: 62: break;
		//;ft61_board.c: 47: switch (ledIndex) {
		LDR 	74H,0 			//01C4 	0874
		XORWI 	0H 			//01C5 	2600
		BTSC 	STATUS,2 		//01C6 	1503
		LJUMP 	1D0H 			//01C7 	39D0
		XORWI 	1H 			//01C8 	2601
		BTSC 	STATUS,2 		//01C9 	1503
		LJUMP 	1D6H 			//01CA 	39D6
		XORWI 	3H 			//01CB 	2603
		BTSC 	STATUS,2 		//01CC 	1503
		LJUMP 	1DCH 			//01CD 	39DC
		LJUMP 	1DCH 			//01CE 	39DC
		RET		 					//01CF 	0004

		//;ft61_board.c: 49: FT61_SetLed1GreenState(greenEnabled);
		LDR 	75H,0 			//01D0 	0875
		LCALL 	1E2H 			//01D1 	31E2
		BCR 	PCLATH,4 		//01D2 	120A
		BCR 	PCLATH,3 		//01D3 	118A

		//;ft61_board.c: 50: FT61_SetLed1BlueState(blueEnabled);
		LDR 	73H,0 			//01D4 	0873
		LJUMP 	352H 			//01D5 	3B52

		//;ft61_board.c: 51: break;
		//;ft61_board.c: 54: FT61_SetLed2GreenState(greenEnabled);
		LDR 	75H,0 			//01D6 	0875
		LCALL 	1EDH 			//01D7 	31ED
		BCR 	PCLATH,4 		//01D8 	120A
		BCR 	PCLATH,3 		//01D9 	118A

		//;ft61_board.c: 55: FT61_SetLed2BlueState(blueEnabled);
		LDR 	73H,0 			//01DA 	0873
		LJUMP 	35DH 			//01DB 	3B5D

		//;ft61_board.c: 56: break;
		//;ft61_board.c: 60: FT61_SetLed3GreenState(greenEnabled);
		LDR 	75H,0 			//01DC 	0875
		LCALL 	373H 			//01DD 	3373
		BCR 	PCLATH,4 		//01DE 	120A
		BCR 	PCLATH,3 		//01DF 	118A

		//;ft61_board.c: 61: FT61_SetLed3BlueState(blueEnabled);
		LDR 	73H,0 			//01E0 	0873
		LJUMP 	368H 			//01E1 	3B68
		STR 	72H 			//01E2 	01F2

		//;ft61_board.c: 17: PC3 = enabled;
		BTSS 	72H,0 			//01E3 	1C72
		LJUMP 	1E9H 			//01E4 	39E9
		BCR 	STATUS,5 		//01E5 	1283
		BCR 	STATUS,6 		//01E6 	1303
		BSR 	7H,3 			//01E7 	1987
		RET		 					//01E8 	0004
		BCR 	STATUS,5 		//01E9 	1283
		BCR 	STATUS,6 		//01EA 	1303
		BCR 	7H,3 			//01EB 	1187
		RET		 					//01EC 	0004
		STR 	72H 			//01ED 	01F2

		//;ft61_board.c: 27: PC1 = enabled;
		BTSS 	72H,0 			//01EE 	1C72
		LJUMP 	1F4H 			//01EF 	39F4
		BCR 	STATUS,5 		//01F0 	1283
		BCR 	STATUS,6 		//01F1 	1303
		BSR 	7H,1 			//01F2 	1887
		RET		 					//01F3 	0004
		BCR 	STATUS,5 		//01F4 	1283
		BCR 	STATUS,6 		//01F5 	1303
		BCR 	7H,1 			//01F6 	1087
		RET		 					//01F7 	0004
		STR 	72H 			//01F8 	01F2

		//;ft61_board.c: 243: PB4 = enabled;
		BTSS 	72H,0 			//01F9 	1C72
		LJUMP 	1FFH 			//01FA 	39FF
		BCR 	STATUS,5 		//01FB 	1283
		BCR 	STATUS,6 		//01FC 	1303
		BSR 	6H,4 			//01FD 	1A06
		RET		 					//01FE 	0004
		BCR 	STATUS,5 		//01FF 	1283
		BCR 	STATUS,6 		//0200 	1303
		BCR 	6H,4 			//0201 	1206
		RET		 					//0202 	0004

		//;lash_curler_app.c: 174: switch (g_lashCurlerApp.level) {
		LJUMP 	20CH 			//0203 	3A0C

		//;lash_curler_app.c: 175: case HEAT_LEVEL_1:
		//;lash_curler_app.c: 176: g_lashCurlerApp.level = HEAT_LEVEL_2;
		CLRR 	28H 			//0204 	0128
		INCR	28H,1 			//0205 	09A8

		//;lash_curler_app.c: 177: break;
		RET		 					//0206 	0004

		//;lash_curler_app.c: 180: g_lashCurlerApp.level = HEAT_LEVEL_3;
		LDWI 	2H 			//0207 	2A02
		STR 	28H 			//0208 	01A8

		//;lash_curler_app.c: 181: break;
		RET		 					//0209 	0004

		//;lash_curler_app.c: 185: g_lashCurlerApp.level = HEAT_LEVEL_1;
		CLRR 	28H 			//020A 	0128

		//;lash_curler_app.c: 186: break;
		RET		 					//020B 	0004
		LDR 	28H,0 			//020C 	0828
		XORWI 	0H 			//020D 	2600
		BTSC 	STATUS,2 		//020E 	1503
		LJUMP 	204H 			//020F 	3A04
		XORWI 	1H 			//0210 	2601
		BTSC 	STATUS,2 		//0211 	1503
		LJUMP 	207H 			//0212 	3A07
		XORWI 	3H 			//0213 	2603
		BTSC 	STATUS,2 		//0214 	1503
		LJUMP 	20AH 			//0215 	3A0A
		LJUMP 	20AH 			//0216 	3A0A
		RET		 					//0217 	0004

		//;lash_curler_app.c: 193: uchar currentTopTempC;
		//;lash_curler_app.c: 194: uchar currentBottomTempC;
		//;lash_curler_app.c: 195: uchar targetTempC;
		//;lash_curler_app.c: 197: currentTopTempC = FT61_Board_ReadTopTemperatureC();
		LCALL 	272H 			//0218 	3272
		BCR 	PCLATH,4 		//0219 	120A
		BCR 	PCLATH,3 		//021A 	118A
		BCR 	STATUS,6 		//021B 	1303
		STR 	3FH 			//021C 	01BF

		//;lash_curler_app.c: 198: currentBottomTempC = FT61_Board_ReadBottomTemperatureC();
		LCALL 	264H 			//021D 	3264
		BCR 	PCLATH,4 		//021E 	120A
		BCR 	PCLATH,3 		//021F 	118A
		BCR 	STATUS,6 		//0220 	1303
		STR 	40H 			//0221 	01C0

		//;lash_curler_app.c: 199: targetTempC = (((g_lashCurlerApp.level) == HEAT_LEVEL_3) ? 75U
		//+                          : (((g_lashCurlerApp.level) == HEAT_LEVEL_2) ? 65U : 55U));
		LDWI 	2H 			//0222 	2A02
		XORWR 	28H,0 			//0223 	0428
		BTSC 	STATUS,2 		//0224 	1503
		LJUMP 	233H 			//0225 	3A33
		DECR 	28H,0 			//0226 	0D28
		BTSC 	STATUS,2 		//0227 	1503
		LJUMP 	22BH 			//0228 	3A2B
		LDWI 	37H 			//0229 	2A37
		LJUMP 	22CH 			//022A 	3A2C
		LDWI 	41H 			//022B 	2A41
		STR 	3DH 			//022C 	01BD
		CLRR 	3EH 			//022D 	013E
		LDR 	3EH,0 			//022E 	083E
		STR 	3CH 			//022F 	01BC
		LDR 	3DH,0 			//0230 	083D
		STR 	3BH 			//0231 	01BB
		LJUMP 	236H 			//0232 	3A36
		LDWI 	4BH 			//0233 	2A4B
		STR 	3BH 			//0234 	01BB
		CLRR 	3CH 			//0235 	013C
		LDR 	3BH,0 			//0236 	083B
		STR 	41H 			//0237 	01C1

		//;lash_curler_app.c: 201: if (currentTopTempC >= (uchar)(targetTempC + 2U)) {
		ADDWI 	2H 			//0238 	2702
		SUBWR 	3FH,0 			//0239 	0C3F
		BTSS 	STATUS,0 		//023A 	1C03
		LJUMP 	23EH 			//023B 	3A3E

		//;lash_curler_app.c: 202: FT61_Board_SetTopHeaterEnabled(0U);
		LDWI 	0H 			//023C 	2A00
		LJUMP 	246H 			//023D 	3A46

		//;lash_curler_app.c: 203: } else if (currentTopTempC <= (uchar)(targetTempC - 2U)) {
		LDWI 	FEH 			//023E 	2AFE
		ADDWR 	41H,0 			//023F 	0B41
		STR 	77H 			//0240 	01F7
		LDR 	3FH,0 			//0241 	083F
		SUBWR 	77H,0 			//0242 	0C77
		BTSS 	STATUS,0 		//0243 	1C03
		LJUMP 	249H 			//0244 	3A49

		//;lash_curler_app.c: 204: FT61_Board_SetTopHeaterEnabled(1U);
		LDWI 	1H 			//0245 	2A01
		LCALL 	1F8H 			//0246 	31F8
		BCR 	PCLATH,4 		//0247 	120A
		BCR 	PCLATH,3 		//0248 	118A

		//;lash_curler_app.c: 205: }
		//;lash_curler_app.c: 207: if (currentBottomTempC >= (uchar)(targetTempC + 2U)) {
		LDR 	41H,0 			//0249 	0841
		ADDWI 	2H 			//024A 	2702
		SUBWR 	40H,0 			//024B 	0C40
		BTSS 	STATUS,0 		//024C 	1C03
		LJUMP 	250H 			//024D 	3A50

		//;lash_curler_app.c: 208: FT61_Board_SetBottomHeaterEnabled(0U);
		LDWI 	0H 			//024E 	2A00
		LJUMP 	259H 			//024F 	3A59

		//;lash_curler_app.c: 209: } else if (currentBottomTempC <= (uchar)(targetTempC - 2U)) {
		LDWI 	FEH 			//0250 	2AFE
		ADDWR 	41H,0 			//0251 	0B41
		STR 	77H 			//0252 	01F7
		LDR 	40H,0 			//0253 	0840
		SUBWR 	77H,0 			//0254 	0C77
		BTSS 	STATUS,0 		//0255 	1C03
		RET		 					//0256 	0004

		//;lash_curler_app.c: 210: FT61_Board_SetBottomHeaterEnabled(1U);
		LDWI 	1H 			//0257 	2A01
		LJUMP 	259H 			//0258 	3A59
		STR 	72H 			//0259 	01F2

		//;ft61_board.c: 248: PB3 = enabled;
		BTSS 	72H,0 			//025A 	1C72
		LJUMP 	260H 			//025B 	3A60
		BCR 	STATUS,5 		//025C 	1283
		BCR 	STATUS,6 		//025D 	1303
		BSR 	6H,3 			//025E 	1986
		RET		 					//025F 	0004
		BCR 	STATUS,5 		//0260 	1283
		BCR 	STATUS,6 		//0261 	1303
		BCR 	6H,3 			//0262 	1186
		RET		 					//0263 	0004

		//;ft61_board.c: 237: g_ntcBottomRawAdc = FT61_Board_GetAdcData(0x02);
		//+                          ]
		LDWI 	2H 			//0264 	2A02
		LCALL 	27FH 			//0265 	327F
		BCR 	PCLATH,4 		//0266 	120A
		BCR 	PCLATH,3 		//0267 	118A
		LDR 	73H,0 			//0268 	0873
		BCR 	STATUS,6 		//0269 	1303
		STR 	25H 			//026A 	01A5
		LDR 	72H,0 			//026B 	0872
		STR 	24H 			//026C 	01A4

		//;ft61_board.c: 238: return FT61_Board_ConvertNtcToTempC(g_ntcBottomRawAdc);
		LDR 	25H,0 			//026D 	0825
		STR 	73H 			//026E 	01F3
		LDR 	24H,0 			//026F 	0824
		STR 	72H 			//0270 	01F2
		LJUMP 	2A0H 			//0271 	3AA0

		//;ft61_board.c: 231: g_ntcTopRawAdc = FT61_Board_GetAdcData(0x04);
		LDWI 	4H 			//0272 	2A04
		LCALL 	27FH 			//0273 	327F
		BCR 	PCLATH,4 		//0274 	120A
		BCR 	PCLATH,3 		//0275 	118A
		LDR 	73H,0 			//0276 	0873
		STR 	7AH 			//0277 	01FA
		LDR 	72H,0 			//0278 	0872
		STR 	79H 			//0279 	01F9

		//;ft61_board.c: 232: return FT61_Board_ConvertNtcToTempC(g_ntcTopRawAdc);
		LDR 	7AH,0 			//027A 	087A
		STR 	73H 			//027B 	01F3
		LDR 	79H,0 			//027C 	0879
		STR 	72H 			//027D 	01F2
		LJUMP 	2A0H 			//027E 	3AA0
		STR 	75H 			//027F 	01F5

		//;ft61_board.c: 68: uchar adcControlValue;
		//;ft61_board.c: 70: adcControlValue = ADCON0 & 0B00000111;
		BSR 	STATUS,6 		//0280 	1B03
		LDR 	13H,0 			//0281 	0813
		STR 	76H 			//0282 	01F6
		LDWI 	7H 			//0283 	2A07
		ANDWR 	76H,1 			//0284 	02F6

		//;ft61_board.c: 71: adcControlValue |= (uchar)(adcChannel << 3);
		LDR 	75H,0 			//0285 	0875
		STR 	74H 			//0286 	01F4
		BCR 	STATUS,0 		//0287 	1003
		RLR 	74H,1 			//0288 	05F4
		BCR 	STATUS,0 		//0289 	1003
		RLR 	74H,1 			//028A 	05F4
		BCR 	STATUS,0 		//028B 	1003
		RLR 	74H,0 			//028C 	0574
		IORWR 	76H,1 			//028D 	03F6

		//;ft61_board.c: 72: ADCON0 = adcControlValue;
		LDR 	76H,0 			//028E 	0876
		STR 	13H 			//028F 	0193

		//;ft61_board.c: 73: __nop();
		NOP		 					//0290 	0000

		//;ft61_board.c: 74: __nop();
		NOP		 					//0291 	0000

		//;ft61_board.c: 75: GO_DONE = 1;
		BCR 	STATUS,5 		//0292 	1283
		BSR 	STATUS,6 		//0293 	1B03
		BSR 	13H,1 			//0294 	1893

		//;ft61_board.c: 76: __nop();
		NOP		 					//0295 	0000

		//;ft61_board.c: 77: while (GO_DONE);
		BCR 	STATUS,5 		//0296 	1283
		BSR 	STATUS,6 		//0297 	1B03
		BTSC 	13H,1 			//0298 	1493
		LJUMP 	296H 			//0299 	3A96

		//;ft61_board.c: 79: return (((uint)ADRESH << 8) | ADRESL);
		LDR 	12H,0 			//029A 	0812
		STR 	73H 			//029B 	01F3
		CLRR 	72H 			//029C 	0172
		LDR 	11H,0 			//029D 	0811
		IORWR 	72H,1 			//029E 	03F2
		RET		 					//029F 	0004

		//;ft61_board.c: 88: if (adcValue <= 1700U) {
		LDWI 	6H 			//02A0 	2A06
		SUBWR 	73H,0 			//02A1 	0C73
		LDWI 	A5H 			//02A2 	2AA5
		BTSC 	STATUS,2 		//02A3 	1503
		SUBWR 	72H,0 			//02A4 	0C72
		BTSS 	STATUS,0 		//02A5 	1C03

		//;ft61_board.c: 89: return 75U;
		RETW 	4BH 			//02A6 	214B

		//;ft61_board.c: 90: }
		//;ft61_board.c: 92: if (adcValue <= 2100U) {
		LDWI 	8H 			//02A7 	2A08
		SUBWR 	73H,0 			//02A8 	0C73
		LDWI 	35H 			//02A9 	2A35
		BTSC 	STATUS,2 		//02AA 	1503
		SUBWR 	72H,0 			//02AB 	0C72
		BTSS 	STATUS,0 		//02AC 	1C03

		//;ft61_board.c: 93: return 65U;
		RETW 	41H 			//02AD 	2141

		//;ft61_board.c: 94: }
		//;ft61_board.c: 96: if (adcValue <= 2500U) {
		LDWI 	9H 			//02AE 	2A09
		SUBWR 	73H,0 			//02AF 	0C73
		LDWI 	C5H 			//02B0 	2AC5
		BTSC 	STATUS,2 		//02B1 	1503
		SUBWR 	72H,0 			//02B2 	0C72
		BTSS 	STATUS,0 		//02B3 	1C03

		//;ft61_board.c: 97: return 55U;
		RETW 	37H 			//02B4 	2137

		//;ft61_board.c: 98: }
		//;ft61_board.c: 100: return 25U;
		RETW 	19H 			//02B5 	2119

		//;lash_curler_app.c: 120: uchar rawPressed;
		//;lash_curler_app.c: 121: PowerKey_t *powerKey;
		//;lash_curler_app.c: 123: rawPressed = FT61_Board_ReadPowerKeyPressed();
		LCALL 	345H 			//02B6 	3345
		BCR 	PCLATH,4 		//02B7 	120A
		BCR 	PCLATH,3 		//02B8 	118A
		STR 	76H 			//02B9 	01F6

		//;lash_curler_app.c: 124: powerKey = &g_lashCurlerApp.powerKey;
		LDWI 	32H 			//02BA 	2A32
		STR 	77H 			//02BB 	01F7

		//;lash_curler_app.c: 125: powerKey->shortPressEvent = 0U;
		ADDWI 	7H 			//02BC 	2707
		STR 	FSR 			//02BD 	0184
		BCR 	STATUS,7 		//02BE 	1383
		CLRR 	INDF 			//02BF 	0100

		//;lash_curler_app.c: 126: powerKey->longPressEvent = 0U;
		LDR 	77H,0 			//02C0 	0877
		ADDWI 	8H 			//02C1 	2708
		STR 	FSR 			//02C2 	0184
		CLRR 	INDF 			//02C3 	0100

		//;lash_curler_app.c: 128: if (rawPressed != powerKey->stablePressed) {
		LDR 	77H,0 			//02C4 	0877
		STR 	FSR 			//02C5 	0184
		LDR 	INDF,0 			//02C6 	0800
		XORWR 	76H,0 			//02C7 	0476
		BTSC 	STATUS,2 		//02C8 	1503
		LJUMP 	2FBH 			//02C9 	3AFB

		//;lash_curler_app.c: 129: powerKey->debounceTicks++;
		INCR	77H,0 			//02CA 	0977
		STR 	FSR 			//02CB 	0184
		INCR	INDF,1 			//02CC 	0980

		//;lash_curler_app.c: 130: if (powerKey->debounceTicks >= 3U) {
		INCR	77H,0 			//02CD 	0977
		STR 	FSR 			//02CE 	0184
		LDWI 	3H 			//02CF 	2A03
		SUBWR 	INDF,0 		//02D0 	0C00

		//;lash_curler_app.c: 131: powerKey->stablePressed = rawPressed;
		LDR 	77H,0 			//02D1 	0877
		STR 	FSR 			//02D2 	0184
		BTSS 	STATUS,0 		//02D3 	1C03
		LJUMP 	300H 			//02D4 	3B00
		LDR 	76H,0 			//02D5 	0876
		STR 	INDF 			//02D6 	0180

		//;lash_curler_app.c: 132: powerKey->debounceTicks = 0;
		INCR	77H,0 			//02D7 	0977
		STR 	FSR 			//02D8 	0184
		CLRR 	INDF 			//02D9 	0100

		//;lash_curler_app.c: 134: if (powerKey->stablePressed == 1U) {
		LDR 	77H,0 			//02DA 	0877
		STR 	FSR 			//02DB 	0184
		DECRSZ 	INDF,0 		//02DC 	0E00
		LJUMP 	2EFH 			//02DD 	3AEF

		//;lash_curler_app.c: 135: powerKey->pressStartMs = nowMs;
		LDR 	77H,0 			//02DE 	0877
		ADDWI 	2H 			//02DF 	2702
		STR 	FSR 			//02E0 	0184
		LDR 	72H,0 			//02E1 	0872
		STR 	INDF 			//02E2 	0180
		INCR	FSR,1 			//02E3 	0984
		LDR 	73H,0 			//02E4 	0873
		STR 	INDF 			//02E5 	0180
		INCR	FSR,1 			//02E6 	0984
		LDR 	74H,0 			//02E7 	0874
		STR 	INDF 			//02E8 	0180
		INCR	FSR,1 			//02E9 	0984
		LDR 	75H,0 			//02EA 	0875
		STR 	INDF 			//02EB 	0180

		//;lash_curler_app.c: 136: powerKey->longPressReported = 0U;
		LDR 	77H,0 			//02EC 	0877
		ADDWI 	6H 			//02ED 	2706
		LJUMP 	2FCH 			//02EE 	3AFC

		//;lash_curler_app.c: 137: } else if (powerKey->longPressReported == 0U) {
		LDR 	77H,0 			//02EF 	0877
		ADDWI 	6H 			//02F0 	2706
		STR 	FSR 			//02F1 	0184
		LDR 	INDF,0 			//02F2 	0800
		BTSS 	STATUS,2 		//02F3 	1D03
		LJUMP 	2FEH 			//02F4 	3AFE

		//;lash_curler_app.c: 138: powerKey->shortPressEvent = 1U;
		LDR 	77H,0 			//02F5 	0877
		ADDWI 	7H 			//02F6 	2707
		STR 	FSR 			//02F7 	0184
		CLRR 	INDF 			//02F8 	0100
		INCR	INDF,1 			//02F9 	0980

		//;lash_curler_app.c: 139: }
		//;lash_curler_app.c: 140: }
		//;lash_curler_app.c: 141: } else {
		LJUMP 	2FEH 			//02FA 	3AFE

		//;lash_curler_app.c: 142: powerKey->debounceTicks = 0;
		INCR	77H,0 			//02FB 	0977
		STR 	FSR 			//02FC 	0184
		CLRR 	INDF 			//02FD 	0100

		//;lash_curler_app.c: 143: }
		//;lash_curler_app.c: 145: if ((powerKey->stablePressed == 1U) &&
		//;lash_curler_app.c: 146: (powerKey->longPressReported == 0U) &&
		//;lash_curler_app.c: 147: ((nowMs - powerKey->pressStartMs) >= 1000UL)) {
		LDR 	77H,0 			//02FE 	0877
		STR 	FSR 			//02FF 	0184
		DECRSZ 	INDF,0 		//0300 	0E00
		RET		 					//0301 	0004
		LDR 	77H,0 			//0302 	0877
		ADDWI 	6H 			//0303 	2706
		STR 	FSR 			//0304 	0184
		LDR 	INDF,0 			//0305 	0800
		BTSS 	STATUS,2 		//0306 	1D03
		RET		 					//0307 	0004
		LDR 	77H,0 			//0308 	0877
		ADDWI 	2H 			//0309 	2702
		STR 	FSR 			//030A 	0184
		LDR 	INDF,0 			//030B 	0800
		STR 	3BH 			//030C 	01BB
		INCR	FSR,1 			//030D 	0984
		LDR 	INDF,0 			//030E 	0800
		STR 	3CH 			//030F 	01BC
		INCR	FSR,1 			//0310 	0984
		LDR 	INDF,0 			//0311 	0800
		STR 	3DH 			//0312 	01BD
		INCR	FSR,1 			//0313 	0984
		LDR 	INDF,0 			//0314 	0800
		STR 	3EH 			//0315 	01BE
		LDR 	72H,0 			//0316 	0872
		STR 	3FH 			//0317 	01BF
		LDR 	73H,0 			//0318 	0873
		STR 	40H 			//0319 	01C0
		LDR 	74H,0 			//031A 	0874
		STR 	41H 			//031B 	01C1
		LDR 	75H,0 			//031C 	0875
		STR 	42H 			//031D 	01C2
		LDR 	3BH,0 			//031E 	083B
		SUBWR 	3FH,1 			//031F 	0CBF
		LDR 	3CH,0 			//0320 	083C
		BTSS 	STATUS,0 		//0321 	1C03
		INCRSZ 	3CH,0 		//0322 	0A3C
		SUBWR 	40H,1 			//0323 	0CC0
		LDR 	3DH,0 			//0324 	083D
		BTSS 	STATUS,0 		//0325 	1C03
		INCRSZ 	3DH,0 		//0326 	0A3D
		SUBWR 	41H,1 			//0327 	0CC1
		LDR 	3EH,0 			//0328 	083E
		BTSS 	STATUS,0 		//0329 	1C03
		INCRSZ 	3EH,0 		//032A 	0A3E
		SUBWR 	42H,1 			//032B 	0CC2
		LDR 	42H,0 			//032C 	0842
		BTSS 	STATUS,2 		//032D 	1D03
		LJUMP 	33AH 			//032E 	3B3A
		LDR 	41H,0 			//032F 	0841
		BTSS 	STATUS,2 		//0330 	1D03
		LJUMP 	33AH 			//0331 	3B3A
		LDWI 	3H 			//0332 	2A03
		SUBWR 	40H,0 			//0333 	0C40
		BTSS 	STATUS,2 		//0334 	1D03
		LJUMP 	338H 			//0335 	3B38
		LDWI 	E8H 			//0336 	2AE8
		SUBWR 	3FH,0 			//0337 	0C3F
		BTSS 	STATUS,0 		//0338 	1C03
		RET		 					//0339 	0004

		//;lash_curler_app.c: 148: powerKey->longPressReported = 1U;
		LDR 	77H,0 			//033A 	0877
		ADDWI 	6H 			//033B 	2706
		STR 	FSR 			//033C 	0184
		CLRR 	INDF 			//033D 	0100
		INCR	INDF,1 			//033E 	0980

		//;lash_curler_app.c: 149: powerKey->longPressEvent = 1U;
		LDR 	77H,0 			//033F 	0877
		ADDWI 	8H 			//0340 	2708
		STR 	FSR 			//0341 	0184
		CLRR 	INDF 			//0342 	0100
		INCR	INDF,1 			//0343 	0980
		RET		 					//0344 	0004

		//;ft61_board.c: 196: if (PA2 == 0) {
		BTSS 	5H,2 			//0345 	1D05

		//;ft61_board.c: 197: return 1U;
		RETW 	1H 			//0346 	2101

		//;ft61_board.c: 198: }
		//;ft61_board.c: 200: return 0U;
		RETW 	0H 			//0347 	2100

		//;ft61_board.c: 218: if (PB2 == 0) {
		BTSS 	6H,2 			//0348 	1D06

		//;ft61_board.c: 219: return CHARGE_STATE_ACTIVE;
		RETW 	1H 			//0349 	2101

		//;ft61_board.c: 220: }
		//;ft61_board.c: 222: if (PA3 == 0) {
		BTSS 	5H,3 			//034A 	1D85

		//;ft61_board.c: 223: return CHARGE_STATE_FULL;
		RETW 	2H 			//034B 	2102

		//;ft61_board.c: 224: }
		//;ft61_board.c: 226: return CHARGE_STATE_IDLE;
		RETW 	0H 			//034C 	2100

		//;ft61_board.c: 205: if (PC7 == 0) {
		BTSS 	7H,7 			//034D 	1F87

		//;ft61_board.c: 206: return MODE_SELECT_GREEN;
		RETW 	1H 			//034E 	2101

		//;ft61_board.c: 207: }
		//;ft61_board.c: 209: if (PA1 == 0) {
		BTSS 	5H,1 			//034F 	1C85

		//;ft61_board.c: 210: return MODE_SELECT_BLUE;
		RETW 	2H 			//0350 	2102

		//;ft61_board.c: 211: }
		//;ft61_board.c: 213: return MODE_SELECT_NONE;
		RETW 	0H 			//0351 	2100
		STR 	72H 			//0352 	01F2

		//;ft61_board.c: 22: PC2 = enabled;
		BTSS 	72H,0 			//0353 	1C72
		LJUMP 	359H 			//0354 	3B59
		BCR 	STATUS,5 		//0355 	1283
		BCR 	STATUS,6 		//0356 	1303
		BSR 	7H,2 			//0357 	1907
		RET		 					//0358 	0004
		BCR 	STATUS,5 		//0359 	1283
		BCR 	STATUS,6 		//035A 	1303
		BCR 	7H,2 			//035B 	1107
		RET		 					//035C 	0004
		STR 	72H 			//035D 	01F2

		//;ft61_board.c: 32: PC0 = enabled;
		BTSS 	72H,0 			//035E 	1C72
		LJUMP 	364H 			//035F 	3B64
		BCR 	STATUS,5 		//0360 	1283
		BCR 	STATUS,6 		//0361 	1303
		BSR 	7H,0 			//0362 	1807
		RET		 					//0363 	0004
		BCR 	STATUS,5 		//0364 	1283
		BCR 	STATUS,6 		//0365 	1303
		BCR 	7H,0 			//0366 	1007
		RET		 					//0367 	0004
		STR 	72H 			//0368 	01F2

		//;ft61_board.c: 42: PB6 = enabled;
		BTSS 	72H,0 			//0369 	1C72
		LJUMP 	36FH 			//036A 	3B6F
		BCR 	STATUS,5 		//036B 	1283
		BCR 	STATUS,6 		//036C 	1303
		BSR 	6H,6 			//036D 	1B06
		RET		 					//036E 	0004
		BCR 	STATUS,5 		//036F 	1283
		BCR 	STATUS,6 		//0370 	1303
		BCR 	6H,6 			//0371 	1306
		RET		 					//0372 	0004
		STR 	72H 			//0373 	01F2

		//;ft61_board.c: 37: PB7 = enabled;
		BTSS 	72H,0 			//0374 	1C72
		LJUMP 	37AH 			//0375 	3B7A
		BCR 	STATUS,5 		//0376 	1283
		BCR 	STATUS,6 		//0377 	1303
		BSR 	6H,7 			//0378 	1B86
		RET		 					//0379 	0004
		BCR 	STATUS,5 		//037A 	1283
		BCR 	STATUS,6 		//037B 	1303
		BCR 	6H,7 			//037C 	1386
		RET		 					//037D 	0004
		STR 	72H 			//037E 	01F2

		//;lash_curler_app.c: 156: g_lashCurlerApp.state = APP_STATE_ON;
		CLRR 	26H 			//037F 	0126
		INCR	26H,1 			//0380 	09A6

		//;lash_curler_app.c: 157: g_lashCurlerApp.mode = mode;
		STR 	27H 			//0381 	01A7

		//;lash_curler_app.c: 158: g_lashCurlerApp.level = HEAT_LEVEL_1;
		CLRR 	28H 			//0382 	0128
		RET		 					//0383 	0004

		//;ft61_board.c: 128: OSCCON = 0B01100001;
		LDWI 	61H 			//0384 	2A61
		BSR 	STATUS,5 		//0385 	1A83
		BCR 	STATUS,6 		//0386 	1303
		STR 	FH 			//0387 	018F

		//;ft61_board.c: 129: INTCON = 0;
		CLRR 	INTCON 			//0388 	010B

		//;ft61_board.c: 131: PORTA = 0B00000000;
		BCR 	STATUS,5 		//0389 	1283
		CLRR 	5H 			//038A 	0105

		//;ft61_board.c: 132: PORTB = 0B00000000;
		CLRR 	6H 			//038B 	0106

		//;ft61_board.c: 133: PORTC = 0B00000000;
		CLRR 	7H 			//038C 	0107

		//;ft61_board.c: 134: PORTD = 0B00000000;
		CLRR 	8H 			//038D 	0108

		//;ft61_board.c: 136: TRISA = 0B11111111;
		LDWI 	FFH 			//038E 	2AFF
		BSR 	STATUS,5 		//038F 	1A83
		STR 	5H 			//0390 	0185

		//;ft61_board.c: 137: TRISB = 0B00100111;
		LDWI 	27H 			//0391 	2A27
		STR 	6H 			//0392 	0186

		//;ft61_board.c: 138: TRISC = 0B11110000;
		LDWI 	F0H 			//0393 	2AF0
		STR 	7H 			//0394 	0187

		//;ft61_board.c: 139: TRISD = 0B11111111;
		LDWI 	FFH 			//0395 	2AFF
		STR 	8H 			//0396 	0188
		BCR 	STATUS,5 		//0397 	1283
		BSR 	STATUS,6 		//0398 	1B03
		BSR 	1H,1 			//0399 	1881

		//;ft61_board.c: 142: WPUA = 0B00001110;
		LDWI 	EH 			//039A 	2A0E
		BSR 	STATUS,5 		//039B 	1A83
		BCR 	STATUS,6 		//039C 	1303
		STR 	14H 			//039D 	0194

		//;ft61_board.c: 143: WPUB = 0B00000100;
		LDWI 	4H 			//039E 	2A04
		STR 	15H 			//039F 	0195

		//;ft61_board.c: 144: WPUC = 0B10000000;
		LDWI 	80H 			//03A0 	2A80
		STR 	16H 			//03A1 	0196

		//;ft61_board.c: 145: WPUD = 0B00000000;
		CLRR 	17H 			//03A2 	0117

		//;ft61_board.c: 146: WPDA = 0B00000000;
		CLRR 	10H 			//03A3 	0110

		//;ft61_board.c: 147: WPDB = 0B00000000;
		CLRR 	11H 			//03A4 	0111

		//;ft61_board.c: 148: WPDC = 0B00000000;
		CLRR 	12H 			//03A5 	0112

		//;ft61_board.c: 149: WPDD = 0B00000000;
		CLRR 	13H 			//03A6 	0113
		BCR 	STATUS,5 		//03A7 	1283
		BSR 	STATUS,6 		//03A8 	1B03
		BCR 	1H,1 			//03A9 	1081

		//;ft61_board.c: 152: OPTION = 0B00001000;
		LDWI 	8H 			//03AA 	2A08
		BSR 	STATUS,5 		//03AB 	1A83
		BCR 	STATUS,6 		//03AC 	1303
		STR 	1H 			//03AD 	0181

		//;ft61_board.c: 153: g_systemTickMs = 0;
		BCR 	STATUS,5 		//03AE 	1283
		CLRR 	20H 			//03AF 	0120
		CLRR 	21H 			//03B0 	0121
		CLRR 	22H 			//03B1 	0122
		CLRR 	23H 			//03B2 	0123

		//;ft61_board.c: 154: g_ntcTopRawAdc = 0;
		CLRR 	79H 			//03B3 	0179
		CLRR 	7AH 			//03B4 	017A

		//;ft61_board.c: 155: g_ntcBottomRawAdc = 0;
		CLRR 	24H 			//03B5 	0124
		CLRR 	25H 			//03B6 	0125
		RET		 					//03B7 	0004

		//;ft61_board.c: 169: ADCON0 = (uchar)(0x04 << 3);
		LDWI 	20H 			//03B8 	2A20
		STR 	13H 			//03B9 	0193

		//;ft61_board.c: 171: ANSEL0 = 0B00010100;
		LDWI 	14H 			//03BA 	2A14
		STR 	1EH 			//03BB 	019E

		//;ft61_board.c: 172: ANSEL1 = 0B00000000;
		CLRR 	1FH 			//03BC 	011F
		BSR 	1H,1 			//03BD 	1881

		//;ft61_board.c: 175: ANSEL2 = 0B00000000;
		BSR 	STATUS,5 		//03BE 	1A83
		BCR 	STATUS,6 		//03BF 	1303
		CLRR 	CH 			//03C0 	010C

		//;ft61_board.c: 176: ANSEL3 = 0B00000000;
		CLRR 	DH 			//03C1 	010D
		BCR 	STATUS,5 		//03C2 	1283
		BSR 	STATUS,6 		//03C3 	1B03
		BCR 	1H,1 			//03C4 	1081

		//;ft61_board.c: 179: ADCON1 = 0B11100101;
		LDWI 	E5H 			//03C5 	2AE5
		STR 	14H 			//03C6 	0194

		//;ft61_board.c: 180: ADCON2 = 0B00000000;
		CLRR 	15H 			//03C7 	0115

		//;ft61_board.c: 181: ADCON3 = 0B00000000;
		CLRR 	16H 			//03C8 	0116

		//;ft61_board.c: 182: ADCMPH = 0;
		CLRR 	FH 			//03C9 	010F

		//;ft61_board.c: 183: LEBCON = 0;
		CLRR 	EH 			//03CA 	010E

		//;ft61_board.c: 184: ADDLY = 0;
		CLRR 	10H 			//03CB 	0110

		//;ft61_board.c: 185: ADON = 1;
		BSR 	13H,0 			//03CC 	1813

		//;ft61_board.c: 186: FT61_Board_DelayMs(1);
		LDWI 	1H 			//03CD 	2A01
		LJUMP 	3CFH 			//03CE 	3BCF
		STR 	72H 			//03CF 	01F2

		//;ft61_board.c: 114: uchar i;
		//;ft61_board.c: 115: uchar j;
		//;ft61_board.c: 117: for (i = 0; i < timeMs; i++) {
		CLRR 	73H 			//03D0 	0173
		LDR 	72H,0 			//03D1 	0872
		SUBWR 	73H,0 			//03D2 	0C73
		BTSC 	STATUS,0 		//03D3 	1403
		RET		 					//03D4 	0004

		//;ft61_board.c: 118: for (j = 0; j < 96; j++) {
		CLRR 	74H 			//03D5 	0174

		//;ft61_board.c: 119: __nop();
		NOP		 					//03D6 	0000

		//;ft61_board.c: 120: __nop();
		NOP		 					//03D7 	0000

		//;ft61_board.c: 121: __nop();
		NOP		 					//03D8 	0000
		LDWI 	60H 			//03D9 	2A60
		INCR	74H,1 			//03DA 	09F4
		SUBWR 	74H,0 			//03DB 	0C74
		BTSS 	STATUS,0 		//03DC 	1C03
		LJUMP 	3D6H 			//03DD 	3BD6
		INCR	73H,1 			//03DE 	09F3
		LJUMP 	3D1H 			//03DF 	3BD1

		//;main.c: 7: FT61_Board_DelayMs(20);
		LDWI 	14H 			//03E0 	2A14
		BCR 	PCLATH,4 		//03E1 	120A
		BCR 	PCLATH,3 		//03E2 	118A
		LCALL 	3CFH 			//03E3 	33CF
		BCR 	PCLATH,4 		//03E4 	120A
		BCR 	PCLATH,3 		//03E5 	118A

		//;main.c: 8: FT61_Board_PowerInitial();
		BCR 	PCLATH,4 		//03E6 	120A
		BCR 	PCLATH,3 		//03E7 	118A
		LCALL 	384H 			//03E8 	3384
		BCR 	PCLATH,4 		//03E9 	120A
		BCR 	PCLATH,3 		//03EA 	118A

		//;main.c: 9: FT61_Board_Timer0Initial();
		BCR 	PCLATH,4 		//03EB 	120A
		BCR 	PCLATH,3 		//03EC 	118A
		LCALL 	419H 			//03ED 	3419
		BCR 	PCLATH,4 		//03EE 	120A
		BCR 	PCLATH,3 		//03EF 	118A

		//;main.c: 10: FT61_Board_AdcInitial();
		BCR 	PCLATH,4 		//03F0 	120A
		BCR 	PCLATH,3 		//03F1 	118A
		LCALL 	3B8H 			//03F2 	33B8
		BCR 	PCLATH,4 		//03F3 	120A
		BCR 	PCLATH,3 		//03F4 	118A

		//;main.c: 11: LashCurlerApp_Init();
		BCR 	PCLATH,4 		//03F5 	120A
		BCR 	PCLATH,3 		//03F6 	118A
		LCALL 	1CH 			//03F7 	301C
		BCR 	PCLATH,4 		//03F8 	120A
		BCR 	PCLATH,3 		//03F9 	118A

		//;main.c: 12: GIE = 1;
		BSR 	INTCON,7 		//03FA 	1B8B

		//;main.c: 15: LashCurlerApp_Task();
		BCR 	PCLATH,4 		//03FB 	120A
		BCR 	PCLATH,3 		//03FC 	118A
		LCALL 	44H 			//03FD 	3044
		BCR 	PCLATH,4 		//03FE 	120A
		BCR 	PCLATH,3 		//03FF 	118A
		CLRWDT	 			//0400 	0001
		LJUMP 	3FBH 			//0401 	3BFB

		//;ft61_board.c: 105: if (T0IE && T0IF) {
		BTSC 	INTCON,5 		//0402 	168B
		BTSS 	INTCON,2 		//0403 	1D0B
		LJUMP 	412H 			//0404 	3C12

		//;ft61_board.c: 106: T0IF = 0;
		BCR 	INTCON,2 		//0405 	110B

		//;ft61_board.c: 107: TMR0 = 0x00;
		BCR 	STATUS,5 		//0406 	1283
		BCR 	STATUS,6 		//0407 	1303
		CLRR 	1H 			//0408 	0101

		//;ft61_board.c: 108: g_systemTickMs += 8UL;
		LDWI 	8H 			//0409 	2A08
		ADDWR 	20H,1 			//040A 	0BA0
		LDWI 	1H 			//040B 	2A01
		BTSC 	STATUS,0 		//040C 	1403
		ADDWR 	21H,1 			//040D 	0BA1
		BTSC 	STATUS,0 		//040E 	1403
		ADDWR 	22H,1 			//040F 	0BA2
		BTSC 	STATUS,0 		//0410 	1403
		ADDWR 	23H,1 			//0411 	0BA3
		LDR 	71H,0 			//0412 	0871
		STR 	PCLATH 			//0413 	018A
		SWAPR 	70H,0 			//0414 	0770
		STR 	STATUS 			//0415 	0183
		SWAPR 	7EH,1 			//0416 	07FE
		SWAPR 	7EH,0 			//0417 	077E
		RETI		 			//0418 	0009

		//;ft61_board.c: 160: OPTION = 0B00000110;
		LDWI 	6H 			//0419 	2A06
		BSR 	STATUS,5 		//041A 	1A83
		STR 	1H 			//041B 	0181

		//;ft61_board.c: 161: TMR0 = 0x00;
		BCR 	STATUS,5 		//041C 	1283
		CLRR 	1H 			//041D 	0101

		//;ft61_board.c: 162: T0IF = 0;
		BCR 	INTCON,2 		//041E 	110B

		//;ft61_board.c: 163: T0CON0 = 0x08;
		LDWI 	8H 			//041F 	2A08
		BSR 	STATUS,6 		//0420 	1B03
		STR 	5H 			//0421 	0185

		//;ft61_board.c: 164: T0IE = 1;
		BSR 	INTCON,5 		//0422 	1A8B
		RET		 					//0423 	0004
		CLRWDT	 			//0424 	0001
		CLRR 	INDF 			//0425 	0100
		INCR	FSR,1 			//0426 	0984
		XORWR 	FSR,0 			//0427 	0404
		BTSC 	STATUS,2 		//0428 	1503
		RETW 	0H 			//0429 	2100
		XORWR 	FSR,0 			//042A 	0404
		LJUMP 	425H 			//042B 	3C25
			END
