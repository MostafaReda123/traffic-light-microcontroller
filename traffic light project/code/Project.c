int short_time;
char mode = 0;
int i;

#define WR portb.b1
#define WY portb.b2
#define WG portb.b3
#define SR portb.b5
#define SY portb.b6
#define SG portb.b7

char manualState = 0;
char lastManualState = 0;
char prevRB4 = 0;

char lastWR, lastWY, lastWG;
char lastSR, lastSY, lastSG;

char manualEntered = 0;

void displayWest(int num) {
    int tens = num / 10;
    int ones = num % 10;
    portc = (tens << 4) | ones;
}

void displaySouth(int num) {
    int tens = num / 10;
    int ones = num % 10;
    portd = (tens << 4) | ones;
}

void countdown(int WTime, char WColor, int STime, char SColor) {
    if (mode == 1) return;

    WR = (WColor == 'R');
    WY = (WColor == 'Y');
    WG = (WColor == 'G');

    SR = (SColor == 'R');
    SY = (SColor == 'Y');
    SG = (SColor == 'G');

    short_time = (WTime < STime) ? WTime : STime;

    for (i = 0; i < short_time; i++) {
        if (mode == 1) return;

        displayWest(WTime - i);
        displaySouth(STime - i);
        delay_ms(1000);
    }
}

void interrupt() {
    if (INTF_bit) {
        delay_ms(50);
        if (!PORTB.B0) {
            mode = 1 - mode;

            if (mode == 1) {
                lastWR = WR;
                lastWY = WY;
                lastWG = WG;

                lastSR = SR;
                lastSY = SY;
                lastSG = SG;

                manualEntered = 1;
            }
        }
        INTF_bit = 0;
    }
}

void main() {
    trisb = 0b00010001;
    TRISE = 0;
    trisc = 0;
    trisd = 0;

    portb = portc = portd = PORTE = 0;

    OPTION_REG.INTEDG = 0;
    INTE_bit = 1;
    GIE_bit = 1;

    while (1) {
        if (mode == 0) {
            PORTE.B0 = 0;

            countdown(20, 'G', 23, 'R');
            countdown(3, 'Y', 3, 'R');
            countdown(15, 'R', 12, 'G');
            countdown(3, 'R', 3, 'Y');
        } else {
            PORTE.B0 = 1;

            if (manualEntered == 1) {
                WR = lastWR;
                WY = lastWY;
                WG = lastWG;

                SR = lastSR;
                SY = lastSY;
                SG = lastSG;

                manualEntered = 2;
            }

            if (PORTB.B4 && !prevRB4) {
                if (manualState == 0) {
                    WG = 0;
                    WY = 1;

                    for (i = 3; i > 0; i--) {
                        porte.b0=0;
                        displayWest(i);
                        displaySouth(i);
                        delay_ms(1000);
                    }

                    WY = 0;
                    WR = 1;
                } else {
                    SG = 0;
                    SY = 1;

                    for (i = 3; i > 0; i--) {
                        porte.b0=0;
                        displaySouth(i);
                        displayWest(i);
                        delay_ms(1000);
                    }

                    SY = 0;
                    SR = 1;
                }

                lastManualState = manualState;
                manualState = 1 - manualState;

                manualEntered = 0;

                delay_ms(200);
            }
            prevRB4 = PORTB.B4;

            if (manualEntered == 0) {
                if (manualState == 0) {
                    WR = 0; WY = 0; WG = 1;
                    SR = 1; SY = 0; SG = 0;
                } else {
                    WR = 1; WY = 0; WG = 0;
                    SR = 0; SY = 0; SG = 1;
                }
            }

            displayWest(0);
            displaySouth(0);
        }
    }
}
