#line 1 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/Practica 2/Pares_Impares.c"
void main() {
ADCON0 = 0X00;
ADCON1 = 0X0F;
CMCON = 0X07;


TRISA = 0XFF;
TRISB = 0X00;
TRISC = 0X00;
TRISD = 0X00;
TRISE = 0X00;


while(1){
if(PORTA.F0 == 1){
 PORTB = 0b10101010;

}
else{
 PORTB = 0b01010101;
}

}

}
