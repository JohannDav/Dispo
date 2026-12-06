
// ==========================================
// CONTROL DE VENTILADOR CON TEMPORIZADOR
// PIC18F4550 - 8 MHz
// mikroC PRO for PIC 7.6.0
// LCD 16x2 - PORTD
// TECLADO 4x4 - PORTB
// LED - RA3
// ==========================================


// 1. CONEXIONES LCD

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


// 2. MAPA DEL TECLADO

char mapa_teclado[17] = {
    ' ',
    '1','2','3','A',
    '4','5','6','B',
    '7','8','9','C',
    '*','0','#','D'
};


// 3. FUNCION PARA LEER EL TECLADO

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


// 4. ESPERAR LIBERACION DE TECLA

void EsperarLiberacion()
{
    while(LeerTeclado() != 0)
    {
        Delay_ms(20);
    }
}


// 5. RETARDO CON DETECCION DE TECLAS NO PERMITIDAS

unsigned short EsperarIntervalo(unsigned short ciclos)
{
    unsigned short i;
    unsigned short tecla;

    for(i = 0; i < ciclos; i++)
    {
        tecla = LeerTeclado();

        if(tecla != 0)
        {
            EsperarLiberacion();
            return 0;
        }

        Delay_ms(10);
    }

    return 1;
}


// 6. PROGRAMA PRINCIPAL

void main()
{
    unsigned short tecla;
    unsigned short duracion;
    unsigned short restante;
    unsigned short falla;
    unsigned short iniciar;

    char letra;

    // CONFIGURACION DEL PIC

    OSCCON = 0xFF;

    ADCON0 = 0x00;
    ADCON1 = 0x0F;
    CMCON = 0x07;

    // CONFIGURACION LCD

    TRISD = 0x00;
    LATD = 0x00;

    // CONFIGURACION TECLADO

    TRISB = 0xFF;
    LATB = 0x00;

    INTCON2.RBPU = 0;

    // CONFIGURACION LED

    TRISA3_bit = 0;
    LATA3_bit = 0;

    Delay_ms(500);

    // INICIALIZAR LCD

    Lcd_Init();
    Lcd_Cmd(_LCD_CLEAR);
    Lcd_Cmd(_LCD_CURSOR_OFF);


    // CICLO PRINCIPAL

    while(1)
    {
        LATA3_bit = 0;

        duracion = 0;
        falla = 0;
        iniciar = 0;

        // PANTALLA INICIAL

        Lcd_Cmd(_LCD_CLEAR);

        Lcd_Out(1,1,"BIENVENIDO");
        Lcd_Out(2,1,"Tiempo: --");


        // SELECCION DE TIEMPO

        while(iniciar == 0 && falla == 0)
        {
            tecla = LeerTeclado();

            if(tecla != 0)
            {
                letra = mapa_teclado[tecla];

                EsperarLiberacion();

                if(letra == '1')
                {
                    duracion = 3;
                    Lcd_Out(2,1,"Tiempo: 30 min ");
                }
                else if(letra == '2')
                {
                    duracion = 6;
                    Lcd_Out(2,1,"Tiempo: 1 hora ");
                }
                else if(letra == '3')
                {
                    duracion = 9;
                    Lcd_Out(2,1,"Tiempo: 90 min ");
                }
                else if(letra == '4')
                {
                    duracion = 12;
                    Lcd_Out(2,1,"Tiempo: 2 horas");
                }
                else if(letra == '*' && duracion != 0)
                {
                    iniciar = 1;
                }
                else
                {
                    falla = 1;
                }
            }

            Delay_ms(20);
        }


        // ESPERA DE MEDIO SEGUNDO

        if(falla == 0 && iniciar == 1)
        {
            if(EsperarIntervalo(50) == 0)
            {
                falla = 1;
            }
        }


        // ENCENDER VENTILADOR

        if(falla == 0 && iniciar == 1)
        {
            LATA3_bit = 1;

            restante = duracion;

            // CUENTA REGRESIVA

            while(restante > 0 && falla == 0)
            {
                Lcd_Out(1,1,"VENTILADOR ON  ");

                Lcd_Out(2,1,"Restan: ");

                Lcd_Chr(2,9,(restante / 10) + '0');
                Lcd_Chr(2,10,(restante % 10) + '0');

                Lcd_Out(2,11," s   ");

                if(EsperarIntervalo(100) == 0)
                {
                    falla = 1;
                }
                else
                {
                    restante--;
                }
            }
        }


        // APAGAR VENTILADOR

        LATA3_bit = 0;


        // PROTOCOLO DE REVISION

        if(falla == 1)
        {
            Lcd_Cmd(_LCD_CLEAR);

            Lcd_Out(1,1,"REVISAR SISTEMA");
            Lcd_Out(2,1,"Presione A");

            while(1)
            {
                tecla = LeerTeclado();

                if(tecla != 0)
                {
                    letra = mapa_teclado[tecla];

                    EsperarLiberacion();

                    if(letra == 'A')
                    {
                        break;
                    }
                }

                Delay_ms(20);
            }
        }

        // AL TERMINAR O REINICIAR

        // REGRESA A BIENVENIDO

    }
}
