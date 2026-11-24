#line 1 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/practica0.c"
void main() {

ADCON0 = 0X00;
ADCON1 = 0X0F;
CMCON = 0X07;


TRISA = 0XFF;
TRISB = 0X00;
TRISC = 0X00;
TRISD = 0X00;
TRISE = 0X00;


while(1)
{
PORTB = PORTA;
}


}
