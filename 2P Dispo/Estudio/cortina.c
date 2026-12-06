
// ==========================================
// MENSAJE DE CORTINA EN LCD
// PIC18F4550 - LCD 1602A
// mikroC PRO 7.6.0
// ==========================================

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


// MENSAJE

char mensaje[] = "HOLA DAVID";


// PROGRAMA PRINCIPAL

void main()
{
    int i;

    // CONFIGURACION DEL RELOJ
    OSCCON = 0xFF;

    // CONFIGURACION DE REGISTROS
    ADCON0 = 0x00;
    ADCON1 = 0x0F;
    CMCON = 0x07;

    // CONFIGURACION DEL PUERTO D
    TRISD = 0x00;
    LATD = 0x00;

    // INICIALIZACION DE LCD
    Delay_ms(50);
    Lcd_Init();

    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Cmd(_LCD_CURSOR_OFF);


    // ANIMACION DE CORTINA

    while(1)
    {
        Lcd_Cmd(_LCD_CLEAR);

        for(i = 0; mensaje[i] != '\0'; i++)
        {
            Lcd_Chr(1,i+1,mensaje[i]);

            Delay_ms(200);
        }

        Delay_ms(1000);
    }
}
