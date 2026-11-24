#line 1 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/Practica 3 Subrutinas de tiempo/subrutinas_tiempo.c"

void main() {

ADCON0 = 0X0F;
OSCCON = 0XFF;


TRISB = 0X00;


while (1)
{
 PORTB = 0b00010000;
 DELAY_MS (1000000);
 PORTB = 0X00;
 DELAY_MS (1000000);


}

}
