
// ==========================================
// PRACTICA - USO DEL TECLADO 4x4
// PIC18F4550 - 8 MHz
// LCD 16x2 EN PUERTO D
// TECLADO 4x4 EN PUERTO B
// ==========================================

// ------------------------------------------
// CONEXIONES DE LA LCD - PUERTO D
// ------------------------------------------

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


// ------------------------------------------
// MAPA DEL TECLADO 4x4
// ------------------------------------------

char mapa_teclado[17] = {
    ' ',
    '1', '2', '3', 'A',
    '4', '5', '6', 'B',
    '7', '8', '9', 'C',
    '*', '0', '#', 'D'
};


// ------------------------------------------
// FUNCION PARA LEER EL TECLADO
// ------------------------------------------

unsigned short LeerTeclado()
{
    unsigned short f, c;

    for(f = 0; f < 4; f++)
    {
        TRISB = 0xFF;
        LATB = 0x00;

        TRISB = 0xFF ^ (1 << f);

        Delay_ms(2);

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


// ------------------------------------------
// PROGRAMA PRINCIPAL
// ------------------------------------------

void main()
{
    unsigned short tecla;
    char letra;

    // CONFIGURACION DE REGISTROS
    ADCON0 = 0x00;
    ADCON1 = 0x0F;
    CMCON = 0x07;

    // CONFIGURAR PUERTO D PARA LA LCD
    TRISD = 0x00;
    LATD = 0x00;

    // CONFIGURAR PUERTO B PARA EL TECLADO
    TRISB = 0xFF;
    LATB = 0x00;

    // ACTIVAR RESISTENCIAS PULL-UP INTERNAS
    INTCON2.RBPU = 0;

    Delay_ms(500);

    // INICIALIZAR LCD
    Lcd_Init();
    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Cmd(_LCD_CURSOR_OFF);

    Lcd_Out(1,1,"USO DEL TECLADO");
    Lcd_Out(2,1,"Tecla:");

    while(1)
    {
        // LEER TECLADO
        tecla = LeerTeclado();

        // MOSTRAR TECLA PRESIONADA
        if(tecla != 0)
        {
            letra = mapa_teclado[tecla];

            Lcd_Out(2,8,"   ");
            Lcd_Chr(2,8,letra);
        }

        Delay_ms(50);
    }
}
