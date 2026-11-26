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
                PORTB = 0b00001110; // J
                break;

            case 1:
                PORTB = 0X5C; // O
                break;

            case 2:
                PORTB = 0X76; // H
                break;

            case 3:
                PORTB = 0X77; // A
                break;

            case 4:
                PORTB = 0X54; // N
                break;

            case 5:
                PORTB = 0X54; // N
                break;

            case 6:
                PORTB = 0X5E; // D
                break;

            case 7:
                PORTB = 0X77; // A
                break;

            case 8:
                PORTB = 0X1C; // V
                break;

            case 9:
                PORTB = 0X04; // I
                break;

            case 10:
                PORTB = 0X5E; // D
                break;

            case 11:
                PORTB = 0X67; // Q
                break;

            case 12:
                PORTB = 0X1C; // U
                break;

            case 13:
                PORTB = 0X04; // I
                break;

            case 14:
                PORTB = 0X50; // R
                break;

            case 15:
                PORTB = 0X04; // I
                break;

            case 16:
                PORTB = 0X54; // N
                break;

            case 17:
                PORTB = 0X5C; // O
                break;

            case 18:
                PORTB = 0X6F; // G
                break;

            case 19:
                PORTB = 0X5C; // O
                break;

            case 20:
                PORTB = 0X54; // N
                break;

            case 21:
                PORTB = 0X5B; // Z
                break;

            case 22:
                PORTB = 0X77; // A
                break;

            case 23:
                PORTB = 0X38; // L
                break;

            case 24:
                PORTB = 0X79; // E
                break;

            case 25:
                PORTB = 0X5B; // Z
                break;

            default:
                PORTB = 0X00;
                break;
        }
    }
}