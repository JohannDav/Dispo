
// ==========================================
// CONEXIONES DE LA LCD - PUERTO D
// PIC18F4550
// ==========================================

// BITS DE CONTROL

sbit LCD_RS at LATD0_bit;
sbit LCD_EN at LATD1_bit;

// BITS DE DATOS

sbit LCD_D4 at LATD4_bit;
sbit LCD_D5 at LATD5_bit;
sbit LCD_D6 at LATD6_bit;
sbit LCD_D7 at LATD7_bit;


// ==========================================
// DIRECCION DE LOS PINES
// ==========================================

sbit LCD_RS_Direction at TRISD0_bit;
sbit LCD_EN_Direction at TRISD1_bit;

sbit LCD_D4_Direction at TRISD4_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D7_Direction at TRISD7_bit;


// ==========================================
// PROGRAMA PRINCIPAL
// ==========================================

void main(void)
{
    // CONFIGURACION DE REGISTROS
    ADCON0 = 0x00;
    ADCON1 = 0x0F;
    CMCON = 0x07;
    OSCCON = 0xFF;

    // CONFIGURACION DE PUERTOS
    TRISD = 0x00;
    LATD = 0x00;

    // INICIALIZACION DE LA LCD
    Delay_ms(50);
    Lcd_Init();

    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Cmd(_LCD_CURSOR_OFF);

    // MOSTRAR MENSAJE
    Lcd_Out(1, 1, "No me repruebe");
    Lcd_Out(2, 1, "prometo no ejercer esto");

    Delay_ms(1000);

    // MARQUESINA
    while(1)
    {
        Lcd_Cmd(_LCD_SHIFT_LEFT);
        Delay_ms(250);
    }
}


