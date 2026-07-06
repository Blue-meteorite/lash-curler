#include "SYSCFG.h"
#include "ft61_board.h"
#include "lash_curler_app.h"

void main(void)
{
    FT61_Board_DelayMs(20);
    FT61_Board_PowerInitial();
    FT61_Board_Timer0Initial();
    FT61_Board_AdcInitial();
    LashCurlerApp_Init();
    GIE = 1;

    while (1) {
        LashCurlerApp_Task();
        CLRWDT();
    }
}
