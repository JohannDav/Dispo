
// ==========================================
// ANIMACION DE CARACTER PERSONALIZADO
// PIC18F4550 - mikroC PRO 7.6.0
// LCD EN PORTD
// ==========================================

// CONEXIONES LCD

sbit LCD_RS at LATD0_bit;
sbit LCD_EN at LATD1_bit;
sbit LCD_D4 at LATD4_bit;
sbit LCD_D5 at LATD5_bit;
sbit LCD_D6 at LATD6_bit;
sbit LCD_D7 at LATD7_bit;

sbit LCD_RS_Direction at TRISD0_bit;
sbit LCD_EN_Direction at TRISD1_bit;
sbit LCD_D4_Direction at TRISD4_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D7_Direction at TRISD7_bit;


// CARACTER GENERADO CON LCD CUSTOM CHAR

const char character[] = {0,0,10,31,14,4,0,0};


// FUNCION GENERADA POR MIKROC

void CustomChar(char pos_row, char pos_char) {
    char i;

    Lcd_Cmd(64);

    for(i = 0; i <= 7; i++)
        Lcd_Chr_CP(character[i]);

    Lcd_Cmd(_LCD_RETURN_HOME);
    Lcd_Chr(pos_row, pos_char, 0);
}


// PROGRAMA PRINCIPAL

void main() {
    int i;

    OSCCON = 0xFF;
    ADCON0 = 0x00;
    ADCON1 = 0x0F;
    CMCON = 0x07;

    TRISD = 0x00;
    LATD = 0x00;

    Delay_ms(50);
    Lcd_Init();

    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Cmd(_LCD_CURSOR_OFF);

    // CARGAR CARACTER PERSONALIZADO
    CustomChar(1,1);

    while(1) {

        // IZQUIERDA A DERECHA
        for(i = 1; i <= 16; i++) {
            Lcd_Chr(1,i,0);
            Delay_ms(250);
            Lcd_Chr(1,i,' ');
        }

        // DERECHA A IZQUIERDA
        for(i = 16; i >= 1; i--) {
            Lcd_Chr(2,i,0);
            Delay_ms(250);
            Lcd_Chr(2,i,' ');
        }

    }
}
