
/*
   ==========================================
   PRACTICA 1 - USO DEL TECLADO
   PIC18F4550 - 8 MHz

   LCD 16x2: PUERTO D
   TECLADO 4x4: PUERTO B
   ==========================================
*/

// ==========================================
// CONEXIONES DE LA LCD - PUERTO D
// ==========================================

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
// LECTURA DEL TECLADO - PUERTO B
// ==========================================

unsigned short LeerTeclado()
{
    unsigned short f, c;

    for(f = 0; f < 4; f++)
    {
        TRISB = 0xFF;
        LATB = 0x00;

        // ACTIVAR UNA FILA COMO SALIDA
        TRISB = 0xFF ^ (1 << f);

        Delay_ms(2);

        // LEER LAS COLUMNAS
        for(c = 0; c < 4; c++)
        {
            if((PORTB & (0x10 << c)) == 0)
            {
                TRISB = 0xFF;
                return f * 4 + c + 1;
            }
        }
    }

    TRISB = 0xFF;
    return 0;
}


// ==========================================
// PROGRAMA PRINCIPAL
// ==========================================

void main()
{
    unsigned short tecla;
    char txt[4];

    // CONFIGURACIONES INICIALES
    ADCON0 = 0x00;
    ADCON1 = 0x0F;
    CMCON = 0x07;

    // CONFIGURAR PUERTO D PARA LA LCD
    TRISD = 0x00;
    LATD = 0x00;

    // CONFIGURAR PUERTO B PARA EL TECLADO
    TRISB = 0xFF;
    LATB = 0x00;

    Delay_ms(500);

    // INICIALIZAR LCD
    Lcd_Init();
    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Cmd(_LCD_CURSOR_OFF);

    Lcd_Out(1,1,"Practica 1 LCD");
    Lcd_Out(2,1,"Tecla:");

    while(1)
    {
        // LEER TECLADO
        tecla = LeerTeclado();

        // ACTUALIZAR LCD SI SE PRESIONA UNA TECLA
        if(tecla != 0)
        {
            ByteToStr(tecla, txt);

            Lcd_Out(2,9,"   ");
            Lcd_Out(2,9,txt);
        }

        Delay_ms(50);
    }
}
