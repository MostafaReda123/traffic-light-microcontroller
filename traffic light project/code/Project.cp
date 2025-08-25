#line 1 "C:/Users/Mostafa/Desktop/Embeded Syestem/project/code/Project.c"
int short_time;
char mode = 0;
int i;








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

  portb.b1  = (WColor == 'R');
  portb.b2  = (WColor == 'Y');
  portb.b3  = (WColor == 'G');

  portb.b5  = (SColor == 'R');
  portb.b6  = (SColor == 'Y');
  portb.b7  = (SColor == 'G');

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
 lastWR =  portb.b1 ;
 lastWY =  portb.b2 ;
 lastWG =  portb.b3 ;

 lastSR =  portb.b5 ;
 lastSY =  portb.b6 ;
 lastSG =  portb.b7 ;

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
  portb.b1  = lastWR;
  portb.b2  = lastWY;
  portb.b3  = lastWG;

  portb.b5  = lastSR;
  portb.b6  = lastSY;
  portb.b7  = lastSG;

 manualEntered = 2;
 }

 if (PORTB.B4 && !prevRB4) {
 if (manualState == 0) {
  portb.b3  = 0;
  portb.b2  = 1;

 for (i = 3; i > 0; i--) {
 porte.b0=0;
 displayWest(i);
 displaySouth(i);
 delay_ms(1000);
 }

  portb.b2  = 0;
  portb.b1  = 1;
 } else {
  portb.b7  = 0;
  portb.b6  = 1;

 for (i = 3; i > 0; i--) {
 porte.b0=0;
 displaySouth(i);
 displayWest(i);
 delay_ms(1000);
 }

  portb.b6  = 0;
  portb.b5  = 1;
 }

 lastManualState = manualState;
 manualState = 1 - manualState;

 manualEntered = 0;

 delay_ms(200);
 }
 prevRB4 = PORTB.B4;

 if (manualEntered == 0) {
 if (manualState == 0) {
  portb.b1  = 0;  portb.b2  = 0;  portb.b3  = 1;
  portb.b5  = 1;  portb.b6  = 0;  portb.b7  = 0;
 } else {
  portb.b1  = 1;  portb.b2  = 0;  portb.b3  = 0;
  portb.b5  = 0;  portb.b6  = 0;  portb.b7  = 1;
 }
 }

 displayWest(0);
 displaySouth(0);
 }
 }
}
