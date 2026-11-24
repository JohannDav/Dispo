void main() {
//Configuracion de registros
ADCON0 = 0X00;
ADCON1 = 0X0F;
CMCON = 0X07;

//COnfiguracion de puertos
TRISA = 0XFF;
TRISB = 0X00;
TRISC = 0X00;
TRISD = 0X00;
TRISE = 0X00;

//Ciclo
while(1)
{
PORTB = PORTA;
}


}