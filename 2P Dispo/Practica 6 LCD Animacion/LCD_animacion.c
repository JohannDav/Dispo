
/*
   ==========================================
   CARACTER PERSONALIZADO EN MOVIMIENTO
   PIC18F4550 - LCD 1602A
   mikroC PRO for PIC 7.6.0
   ==========================================
*/

// CONEXIONES DE LA LCD - PUERTO D

sbit LCD_RS at LATD0_bit;
sbit LCD_EN at LATD1_bit;

sbit LCD_D4 at LATD4_bit;
sbit LCD_D5 at LATD5_bit;
sbit LCD_D6 at LATD6_bit;
sbit LCD_D7 at LATD7_bit;

// DIRECCION DE LOS PINES

sbit LCD_RS_Direction at TRISD0_bit;
sbit LCD_EN_Direction at TRISD1_bit;

sbit LCD_D4_Direction at TRISD4_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D7_Direction at TRISD7_bit;


// ==========================================
// CARACTER PERSONALIZADO 5x7
// ==========================================

const char caracter[8] = {
    0x1F,
    0x10,
    0x1F,
    0x04,
    0x1F,
    0x04,
    0x11,
    0x00
};


// ==========================================
// PROGRAMA PRINCIPAL
// ==========================================

void main(void)
{
    int i;

    // CONFIGURACION DE REGISTROS
    ADCON0 = 0x00;
    ADCON1 = 0x0F;
    CMCON = 0x07;
    OSCCON = 0xFF;

    // CONFIGURACION DE PUERTOS
    TRISD = 0x00;
    LATD = 0x00;

    // INICIALIZACION DE LCD
    Delay_ms(50);
    Lcd_Init();

    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Cmd(_LCD_CURSOR_OFF);

    // GUARDAR CARACTER EN CGRAM
    Lcd_Cmd(0x40);

    for(i = 0; i < 8; i++)
    {
        Lcd_Chr_CP(caracter[i]);
    }

    // ======================================
    // ANIMACION INFINITA
    // ======================================

    while(1)
    {
        // RECORRIDO DE IZQUIERDA A DERECHA
        // PRIMERA FILA

        for(i = 1; i <= 16; i++)
        {
            Lcd_Chr(1, i, 0);

            Delay_ms(500);  // PAUSA ENTRE CADA POSICION DEL RECORRIDO

            Lcd_Chr(1, i, ' ');
        }

        // RECORRIDO DE DERECHA A IZQUIERDA
        // SEGUNDA FILA

        for(i = 16; i >= 1; i--)
        {
            Lcd_Chr(2, i, 0);

            Delay_ms(500);  // PAUSA ENTRE CADA POSICION DEL RECORRIDO

            Lcd_Chr(2, i, ' ');
        }

        Delay_ms(500);  // PAUSA ANTES DE VOLVER A INICIAR LA ANIMACION
    }
}
