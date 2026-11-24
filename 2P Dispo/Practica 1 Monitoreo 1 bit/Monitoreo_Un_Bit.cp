#line 1 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/Practica 1/Monitoreo_Un_Bit.c"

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
 if(PORTA.F2 == 1)
 {
 PORTB = 0b01101010;
 }
 else
 {
 PORTB = 0b00000001;
 }

}

}
