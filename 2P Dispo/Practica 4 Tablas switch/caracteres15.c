
void main()
{
    // CONFIGURACION DE REGISTROS
    ADCON0 = 0X00;
    ADCON1 = 0X0F;
    CMCON = 0X07;

    // Configuracion de puertos
    TRISA = 0XFF;
    TRISB = 0X00;

    while(1)
    {
        switch(PORTA)
        {
            case 0:
                PORTB = 0X76; // H
                break;

            case 1:
                PORTB = 0X5C; // O
                break;

            case 2:
                PORTB = 0X54; // N
                break;

            case 3:
                PORTB = 0X79; // E
                break;

            case 4:
                PORTB = 0X66; // Y
                break;

            case 5:
                PORTB = 0X58; // C
                break;

            case 6:
                PORTB = 0X5C; // O
                break;

            case 7:
                PORTB = 0X54; // N
                break;

            case 8:
                PORTB = 0X3E; // U
                break;

            case 9:
                PORTB = 0X73; // P
                break;

            case 10:
                PORTB = 0X06; // I
                break;

            case 11:
                PORTB = 0X06; // I
                break;

            case 12:
                PORTB = 0X39; // C
                break;

            case 13:
                PORTB = 0X6D; // S
                break;

            case 14:
                PORTB = 0X77; // A
                break;

            default:
                PORTB = 0X00;
                break;
        }
    }
}
