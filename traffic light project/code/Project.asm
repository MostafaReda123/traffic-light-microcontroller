
_displayWest:

;Project.c,21 :: 		void displayWest(int num) {
;Project.c,22 :: 		int tens = num / 10;
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       FARG_displayWest_num+0, 0
	MOVWF      R0+0
	MOVF       FARG_displayWest_num+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R0+0, 0
	MOVWF      FLOC__displayWest+0
	MOVF       R0+1, 0
	MOVWF      FLOC__displayWest+1
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       FARG_displayWest_num+0, 0
	MOVWF      R0+0
	MOVF       FARG_displayWest_num+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
;Project.c,24 :: 		portc = (tens << 4) | ones;
	MOVLW      4
	MOVWF      R3+0
	MOVF       FLOC__displayWest+0, 0
	MOVWF      R2+0
	MOVF       R3+0, 0
L__displayWest36:
	BTFSC      STATUS+0, 2
	GOTO       L__displayWest37
	RLF        R2+0, 1
	BCF        R2+0, 0
	ADDLW      255
	GOTO       L__displayWest36
L__displayWest37:
	MOVF       R0+0, 0
	IORWF      R2+0, 0
	MOVWF      PORTC+0
;Project.c,25 :: 		}
L_end_displayWest:
	RETURN
; end of _displayWest

_displaySouth:

;Project.c,27 :: 		void displaySouth(int num) {
;Project.c,28 :: 		int tens = num / 10;
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       FARG_displaySouth_num+0, 0
	MOVWF      R0+0
	MOVF       FARG_displaySouth_num+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R0+0, 0
	MOVWF      FLOC__displaySouth+0
	MOVF       R0+1, 0
	MOVWF      FLOC__displaySouth+1
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       FARG_displaySouth_num+0, 0
	MOVWF      R0+0
	MOVF       FARG_displaySouth_num+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
;Project.c,30 :: 		portd = (tens << 4) | ones;
	MOVLW      4
	MOVWF      R3+0
	MOVF       FLOC__displaySouth+0, 0
	MOVWF      R2+0
	MOVF       R3+0, 0
L__displaySouth39:
	BTFSC      STATUS+0, 2
	GOTO       L__displaySouth40
	RLF        R2+0, 1
	BCF        R2+0, 0
	ADDLW      255
	GOTO       L__displaySouth39
L__displaySouth40:
	MOVF       R0+0, 0
	IORWF      R2+0, 0
	MOVWF      PORTD+0
;Project.c,31 :: 		}
L_end_displaySouth:
	RETURN
; end of _displaySouth

_countdown:

;Project.c,33 :: 		void countdown(int WTime, char WColor, int STime, char SColor) {
;Project.c,34 :: 		if (mode == 1) return;
	MOVF       _mode+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_countdown0
	GOTO       L_end_countdown
L_countdown0:
;Project.c,36 :: 		WR = (WColor == 'R');
	MOVF       FARG_countdown_WColor+0, 0
	XORLW      82
	MOVLW      1
	BTFSS      STATUS+0, 2
	MOVLW      0
	MOVWF      R0+0
	BTFSC      R0+0, 0
	GOTO       L__countdown42
	BCF        PORTB+0, 1
	GOTO       L__countdown43
L__countdown42:
	BSF        PORTB+0, 1
L__countdown43:
;Project.c,37 :: 		WY = (WColor == 'Y');
	MOVF       FARG_countdown_WColor+0, 0
	XORLW      89
	MOVLW      1
	BTFSS      STATUS+0, 2
	MOVLW      0
	MOVWF      R0+0
	BTFSC      R0+0, 0
	GOTO       L__countdown44
	BCF        PORTB+0, 2
	GOTO       L__countdown45
L__countdown44:
	BSF        PORTB+0, 2
L__countdown45:
;Project.c,38 :: 		WG = (WColor == 'G');
	MOVF       FARG_countdown_WColor+0, 0
	XORLW      71
	MOVLW      1
	BTFSS      STATUS+0, 2
	MOVLW      0
	MOVWF      R0+0
	BTFSC      R0+0, 0
	GOTO       L__countdown46
	BCF        PORTB+0, 3
	GOTO       L__countdown47
L__countdown46:
	BSF        PORTB+0, 3
L__countdown47:
;Project.c,40 :: 		SR = (SColor == 'R');
	MOVF       FARG_countdown_SColor+0, 0
	XORLW      82
	MOVLW      1
	BTFSS      STATUS+0, 2
	MOVLW      0
	MOVWF      R0+0
	BTFSC      R0+0, 0
	GOTO       L__countdown48
	BCF        PORTB+0, 5
	GOTO       L__countdown49
L__countdown48:
	BSF        PORTB+0, 5
L__countdown49:
;Project.c,41 :: 		SY = (SColor == 'Y');
	MOVF       FARG_countdown_SColor+0, 0
	XORLW      89
	MOVLW      1
	BTFSS      STATUS+0, 2
	MOVLW      0
	MOVWF      R0+0
	BTFSC      R0+0, 0
	GOTO       L__countdown50
	BCF        PORTB+0, 6
	GOTO       L__countdown51
L__countdown50:
	BSF        PORTB+0, 6
L__countdown51:
;Project.c,42 :: 		SG = (SColor == 'G');
	MOVF       FARG_countdown_SColor+0, 0
	XORLW      71
	MOVLW      1
	BTFSS      STATUS+0, 2
	MOVLW      0
	MOVWF      R0+0
	BTFSC      R0+0, 0
	GOTO       L__countdown52
	BCF        PORTB+0, 7
	GOTO       L__countdown53
L__countdown52:
	BSF        PORTB+0, 7
L__countdown53:
;Project.c,44 :: 		short_time = (WTime < STime) ? WTime : STime;
	MOVLW      128
	XORWF      FARG_countdown_WTime+1, 0
	MOVWF      R0+0
	MOVLW      128
	XORWF      FARG_countdown_STime+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__countdown54
	MOVF       FARG_countdown_STime+0, 0
	SUBWF      FARG_countdown_WTime+0, 0
L__countdown54:
	BTFSC      STATUS+0, 0
	GOTO       L_countdown1
	MOVF       FARG_countdown_WTime+0, 0
	MOVWF      ?FLOC___countdownT28+0
	MOVF       FARG_countdown_WTime+1, 0
	MOVWF      ?FLOC___countdownT28+1
	GOTO       L_countdown2
L_countdown1:
	MOVF       FARG_countdown_STime+0, 0
	MOVWF      ?FLOC___countdownT28+0
	MOVF       FARG_countdown_STime+1, 0
	MOVWF      ?FLOC___countdownT28+1
L_countdown2:
	MOVF       ?FLOC___countdownT28+0, 0
	MOVWF      _short_time+0
	MOVF       ?FLOC___countdownT28+1, 0
	MOVWF      _short_time+1
;Project.c,46 :: 		for (i = 0; i < short_time; i++) {
	CLRF       _i+0
	CLRF       _i+1
L_countdown3:
	MOVLW      128
	XORWF      _i+1, 0
	MOVWF      R0+0
	MOVLW      128
	XORWF      _short_time+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__countdown55
	MOVF       _short_time+0, 0
	SUBWF      _i+0, 0
L__countdown55:
	BTFSC      STATUS+0, 0
	GOTO       L_countdown4
;Project.c,47 :: 		if (mode == 1) return;
	MOVF       _mode+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_countdown6
	GOTO       L_end_countdown
L_countdown6:
;Project.c,49 :: 		displayWest(WTime - i);
	MOVF       _i+0, 0
	SUBWF      FARG_countdown_WTime+0, 0
	MOVWF      FARG_displayWest_num+0
	MOVF       _i+1, 0
	BTFSS      STATUS+0, 0
	ADDLW      1
	SUBWF      FARG_countdown_WTime+1, 0
	MOVWF      FARG_displayWest_num+1
	CALL       _displayWest+0
;Project.c,50 :: 		displaySouth(STime - i);
	MOVF       _i+0, 0
	SUBWF      FARG_countdown_STime+0, 0
	MOVWF      FARG_displaySouth_num+0
	MOVF       _i+1, 0
	BTFSS      STATUS+0, 0
	ADDLW      1
	SUBWF      FARG_countdown_STime+1, 0
	MOVWF      FARG_displaySouth_num+1
	CALL       _displaySouth+0
;Project.c,51 :: 		delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_countdown7:
	DECFSZ     R13+0, 1
	GOTO       L_countdown7
	DECFSZ     R12+0, 1
	GOTO       L_countdown7
	DECFSZ     R11+0, 1
	GOTO       L_countdown7
	NOP
	NOP
;Project.c,46 :: 		for (i = 0; i < short_time; i++) {
	INCF       _i+0, 1
	BTFSC      STATUS+0, 2
	INCF       _i+1, 1
;Project.c,52 :: 		}
	GOTO       L_countdown3
L_countdown4:
;Project.c,53 :: 		}
L_end_countdown:
	RETURN
; end of _countdown

_interrupt:
	MOVWF      R15+0
	SWAPF      STATUS+0, 0
	CLRF       STATUS+0
	MOVWF      ___saveSTATUS+0
	MOVF       PCLATH+0, 0
	MOVWF      ___savePCLATH+0
	CLRF       PCLATH+0

;Project.c,55 :: 		void interrupt() {
;Project.c,56 :: 		if (INTF_bit) {
	BTFSS      INTF_bit+0, BitPos(INTF_bit+0)
	GOTO       L_interrupt8
;Project.c,57 :: 		delay_ms(50);
	MOVLW      130
	MOVWF      R12+0
	MOVLW      221
	MOVWF      R13+0
L_interrupt9:
	DECFSZ     R13+0, 1
	GOTO       L_interrupt9
	DECFSZ     R12+0, 1
	GOTO       L_interrupt9
	NOP
	NOP
;Project.c,58 :: 		if (!PORTB.B0) {
	BTFSC      PORTB+0, 0
	GOTO       L_interrupt10
;Project.c,59 :: 		mode = 1 - mode;
	MOVF       _mode+0, 0
	SUBLW      1
	MOVWF      _mode+0
;Project.c,61 :: 		if (mode == 1) {
	MOVF       _mode+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_interrupt11
;Project.c,62 :: 		lastWR = WR;
	MOVLW      0
	BTFSC      PORTB+0, 1
	MOVLW      1
	MOVWF      _lastWR+0
;Project.c,63 :: 		lastWY = WY;
	MOVLW      0
	BTFSC      PORTB+0, 2
	MOVLW      1
	MOVWF      _lastWY+0
;Project.c,64 :: 		lastWG = WG;
	MOVLW      0
	BTFSC      PORTB+0, 3
	MOVLW      1
	MOVWF      _lastWG+0
;Project.c,66 :: 		lastSR = SR;
	MOVLW      0
	BTFSC      PORTB+0, 5
	MOVLW      1
	MOVWF      _lastSR+0
;Project.c,67 :: 		lastSY = SY;
	MOVLW      0
	BTFSC      PORTB+0, 6
	MOVLW      1
	MOVWF      _lastSY+0
;Project.c,68 :: 		lastSG = SG;
	MOVLW      0
	BTFSC      PORTB+0, 7
	MOVLW      1
	MOVWF      _lastSG+0
;Project.c,70 :: 		manualEntered = 1;
	MOVLW      1
	MOVWF      _manualEntered+0
;Project.c,71 :: 		}
L_interrupt11:
;Project.c,72 :: 		}
L_interrupt10:
;Project.c,73 :: 		INTF_bit = 0;
	BCF        INTF_bit+0, BitPos(INTF_bit+0)
;Project.c,74 :: 		}
L_interrupt8:
;Project.c,75 :: 		}
L_end_interrupt:
L__interrupt57:
	MOVF       ___savePCLATH+0, 0
	MOVWF      PCLATH+0
	SWAPF      ___saveSTATUS+0, 0
	MOVWF      STATUS+0
	SWAPF      R15+0, 1
	SWAPF      R15+0, 0
	RETFIE
; end of _interrupt

_main:

;Project.c,77 :: 		void main() {
;Project.c,78 :: 		trisb = 0b00010001;
	MOVLW      17
	MOVWF      TRISB+0
;Project.c,79 :: 		TRISE = 0;
	CLRF       TRISE+0
;Project.c,80 :: 		trisc = 0;
	CLRF       TRISC+0
;Project.c,81 :: 		trisd = 0;
	CLRF       TRISD+0
;Project.c,83 :: 		portb = portc = portd = PORTE = 0;
	CLRF       PORTE+0
	MOVF       PORTE+0, 0
	MOVWF      PORTD+0
	MOVF       PORTD+0, 0
	MOVWF      PORTC+0
	MOVF       PORTC+0, 0
	MOVWF      PORTB+0
;Project.c,85 :: 		OPTION_REG.INTEDG = 0;
	BCF        OPTION_REG+0, 6
;Project.c,86 :: 		INTE_bit = 1;
	BSF        INTE_bit+0, BitPos(INTE_bit+0)
;Project.c,87 :: 		GIE_bit = 1;
	BSF        GIE_bit+0, BitPos(GIE_bit+0)
;Project.c,89 :: 		while (1) {
L_main12:
;Project.c,90 :: 		if (mode == 0) {
	MOVF       _mode+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main14
;Project.c,91 :: 		PORTE.B0 = 0;
	BCF        PORTE+0, 0
;Project.c,93 :: 		countdown(20, 'G', 23, 'R');
	MOVLW      20
	MOVWF      FARG_countdown_WTime+0
	MOVLW      0
	MOVWF      FARG_countdown_WTime+1
	MOVLW      71
	MOVWF      FARG_countdown_WColor+0
	MOVLW      23
	MOVWF      FARG_countdown_STime+0
	MOVLW      0
	MOVWF      FARG_countdown_STime+1
	MOVLW      82
	MOVWF      FARG_countdown_SColor+0
	CALL       _countdown+0
;Project.c,94 :: 		countdown(3, 'Y', 3, 'R');
	MOVLW      3
	MOVWF      FARG_countdown_WTime+0
	MOVLW      0
	MOVWF      FARG_countdown_WTime+1
	MOVLW      89
	MOVWF      FARG_countdown_WColor+0
	MOVLW      3
	MOVWF      FARG_countdown_STime+0
	MOVLW      0
	MOVWF      FARG_countdown_STime+1
	MOVLW      82
	MOVWF      FARG_countdown_SColor+0
	CALL       _countdown+0
;Project.c,95 :: 		countdown(15, 'R', 12, 'G');
	MOVLW      15
	MOVWF      FARG_countdown_WTime+0
	MOVLW      0
	MOVWF      FARG_countdown_WTime+1
	MOVLW      82
	MOVWF      FARG_countdown_WColor+0
	MOVLW      12
	MOVWF      FARG_countdown_STime+0
	MOVLW      0
	MOVWF      FARG_countdown_STime+1
	MOVLW      71
	MOVWF      FARG_countdown_SColor+0
	CALL       _countdown+0
;Project.c,96 :: 		countdown(3, 'R', 3, 'Y');
	MOVLW      3
	MOVWF      FARG_countdown_WTime+0
	MOVLW      0
	MOVWF      FARG_countdown_WTime+1
	MOVLW      82
	MOVWF      FARG_countdown_WColor+0
	MOVLW      3
	MOVWF      FARG_countdown_STime+0
	MOVLW      0
	MOVWF      FARG_countdown_STime+1
	MOVLW      89
	MOVWF      FARG_countdown_SColor+0
	CALL       _countdown+0
;Project.c,97 :: 		} else {
	GOTO       L_main15
L_main14:
;Project.c,98 :: 		PORTE.B0 = 1;
	BSF        PORTE+0, 0
;Project.c,100 :: 		if (manualEntered == 1) {
	MOVF       _manualEntered+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_main16
;Project.c,101 :: 		WR = lastWR;
	BTFSC      _lastWR+0, 0
	GOTO       L__main59
	BCF        PORTB+0, 1
	GOTO       L__main60
L__main59:
	BSF        PORTB+0, 1
L__main60:
;Project.c,102 :: 		WY = lastWY;
	BTFSC      _lastWY+0, 0
	GOTO       L__main61
	BCF        PORTB+0, 2
	GOTO       L__main62
L__main61:
	BSF        PORTB+0, 2
L__main62:
;Project.c,103 :: 		WG = lastWG;
	BTFSC      _lastWG+0, 0
	GOTO       L__main63
	BCF        PORTB+0, 3
	GOTO       L__main64
L__main63:
	BSF        PORTB+0, 3
L__main64:
;Project.c,105 :: 		SR = lastSR;
	BTFSC      _lastSR+0, 0
	GOTO       L__main65
	BCF        PORTB+0, 5
	GOTO       L__main66
L__main65:
	BSF        PORTB+0, 5
L__main66:
;Project.c,106 :: 		SY = lastSY;
	BTFSC      _lastSY+0, 0
	GOTO       L__main67
	BCF        PORTB+0, 6
	GOTO       L__main68
L__main67:
	BSF        PORTB+0, 6
L__main68:
;Project.c,107 :: 		SG = lastSG;
	BTFSC      _lastSG+0, 0
	GOTO       L__main69
	BCF        PORTB+0, 7
	GOTO       L__main70
L__main69:
	BSF        PORTB+0, 7
L__main70:
;Project.c,109 :: 		manualEntered = 2;
	MOVLW      2
	MOVWF      _manualEntered+0
;Project.c,110 :: 		}
L_main16:
;Project.c,112 :: 		if (PORTB.B4 && !prevRB4) {
	BTFSS      PORTB+0, 4
	GOTO       L_main19
	MOVF       _prevRB4+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L_main19
L__main34:
;Project.c,113 :: 		if (manualState == 0) {
	MOVF       _manualState+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main20
;Project.c,114 :: 		WG = 0;
	BCF        PORTB+0, 3
;Project.c,115 :: 		WY = 1;
	BSF        PORTB+0, 2
;Project.c,117 :: 		for (i = 3; i > 0; i--) {
	MOVLW      3
	MOVWF      _i+0
	MOVLW      0
	MOVWF      _i+1
L_main21:
	MOVLW      128
	MOVWF      R0+0
	MOVLW      128
	XORWF      _i+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main71
	MOVF       _i+0, 0
	SUBLW      0
L__main71:
	BTFSC      STATUS+0, 0
	GOTO       L_main22
;Project.c,118 :: 		porte.b0=0;
	BCF        PORTE+0, 0
;Project.c,119 :: 		displayWest(i);
	MOVF       _i+0, 0
	MOVWF      FARG_displayWest_num+0
	MOVF       _i+1, 0
	MOVWF      FARG_displayWest_num+1
	CALL       _displayWest+0
;Project.c,120 :: 		displaySouth(i);
	MOVF       _i+0, 0
	MOVWF      FARG_displaySouth_num+0
	MOVF       _i+1, 0
	MOVWF      FARG_displaySouth_num+1
	CALL       _displaySouth+0
;Project.c,121 :: 		delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_main24:
	DECFSZ     R13+0, 1
	GOTO       L_main24
	DECFSZ     R12+0, 1
	GOTO       L_main24
	DECFSZ     R11+0, 1
	GOTO       L_main24
	NOP
	NOP
;Project.c,117 :: 		for (i = 3; i > 0; i--) {
	MOVLW      1
	SUBWF      _i+0, 1
	BTFSS      STATUS+0, 0
	DECF       _i+1, 1
;Project.c,122 :: 		}
	GOTO       L_main21
L_main22:
;Project.c,124 :: 		WY = 0;
	BCF        PORTB+0, 2
;Project.c,125 :: 		WR = 1;
	BSF        PORTB+0, 1
;Project.c,126 :: 		} else {
	GOTO       L_main25
L_main20:
;Project.c,127 :: 		SG = 0;
	BCF        PORTB+0, 7
;Project.c,128 :: 		SY = 1;
	BSF        PORTB+0, 6
;Project.c,130 :: 		for (i = 3; i > 0; i--) {
	MOVLW      3
	MOVWF      _i+0
	MOVLW      0
	MOVWF      _i+1
L_main26:
	MOVLW      128
	MOVWF      R0+0
	MOVLW      128
	XORWF      _i+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main72
	MOVF       _i+0, 0
	SUBLW      0
L__main72:
	BTFSC      STATUS+0, 0
	GOTO       L_main27
;Project.c,131 :: 		porte.b0=0;
	BCF        PORTE+0, 0
;Project.c,132 :: 		displaySouth(i);
	MOVF       _i+0, 0
	MOVWF      FARG_displaySouth_num+0
	MOVF       _i+1, 0
	MOVWF      FARG_displaySouth_num+1
	CALL       _displaySouth+0
;Project.c,133 :: 		displayWest(i);
	MOVF       _i+0, 0
	MOVWF      FARG_displayWest_num+0
	MOVF       _i+1, 0
	MOVWF      FARG_displayWest_num+1
	CALL       _displayWest+0
;Project.c,134 :: 		delay_ms(1000);
	MOVLW      11
	MOVWF      R11+0
	MOVLW      38
	MOVWF      R12+0
	MOVLW      93
	MOVWF      R13+0
L_main29:
	DECFSZ     R13+0, 1
	GOTO       L_main29
	DECFSZ     R12+0, 1
	GOTO       L_main29
	DECFSZ     R11+0, 1
	GOTO       L_main29
	NOP
	NOP
;Project.c,130 :: 		for (i = 3; i > 0; i--) {
	MOVLW      1
	SUBWF      _i+0, 1
	BTFSS      STATUS+0, 0
	DECF       _i+1, 1
;Project.c,135 :: 		}
	GOTO       L_main26
L_main27:
;Project.c,137 :: 		SY = 0;
	BCF        PORTB+0, 6
;Project.c,138 :: 		SR = 1;
	BSF        PORTB+0, 5
;Project.c,139 :: 		}
L_main25:
;Project.c,141 :: 		lastManualState = manualState;
	MOVF       _manualState+0, 0
	MOVWF      _lastManualState+0
;Project.c,142 :: 		manualState = 1 - manualState;
	MOVF       _manualState+0, 0
	SUBLW      1
	MOVWF      _manualState+0
;Project.c,144 :: 		manualEntered = 0;
	CLRF       _manualEntered+0
;Project.c,146 :: 		delay_ms(200);
	MOVLW      3
	MOVWF      R11+0
	MOVLW      8
	MOVWF      R12+0
	MOVLW      119
	MOVWF      R13+0
L_main30:
	DECFSZ     R13+0, 1
	GOTO       L_main30
	DECFSZ     R12+0, 1
	GOTO       L_main30
	DECFSZ     R11+0, 1
	GOTO       L_main30
;Project.c,147 :: 		}
L_main19:
;Project.c,148 :: 		prevRB4 = PORTB.B4;
	MOVLW      0
	BTFSC      PORTB+0, 4
	MOVLW      1
	MOVWF      _prevRB4+0
;Project.c,150 :: 		if (manualEntered == 0) {
	MOVF       _manualEntered+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main31
;Project.c,151 :: 		if (manualState == 0) {
	MOVF       _manualState+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_main32
;Project.c,152 :: 		WR = 0; WY = 0; WG = 1;
	BCF        PORTB+0, 1
	BCF        PORTB+0, 2
	BSF        PORTB+0, 3
;Project.c,153 :: 		SR = 1; SY = 0; SG = 0;
	BSF        PORTB+0, 5
	BCF        PORTB+0, 6
	BCF        PORTB+0, 7
;Project.c,154 :: 		} else {
	GOTO       L_main33
L_main32:
;Project.c,155 :: 		WR = 1; WY = 0; WG = 0;
	BSF        PORTB+0, 1
	BCF        PORTB+0, 2
	BCF        PORTB+0, 3
;Project.c,156 :: 		SR = 0; SY = 0; SG = 1;
	BCF        PORTB+0, 5
	BCF        PORTB+0, 6
	BSF        PORTB+0, 7
;Project.c,157 :: 		}
L_main33:
;Project.c,158 :: 		}
L_main31:
;Project.c,160 :: 		displayWest(0);
	CLRF       FARG_displayWest_num+0
	CLRF       FARG_displayWest_num+1
	CALL       _displayWest+0
;Project.c,161 :: 		displaySouth(0);
	CLRF       FARG_displaySouth_num+0
	CLRF       FARG_displaySouth_num+1
	CALL       _displaySouth+0
;Project.c,162 :: 		}
L_main15:
;Project.c,163 :: 		}
	GOTO       L_main12
;Project.c,164 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
