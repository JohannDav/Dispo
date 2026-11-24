#line 1 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/Practica 3/cuatro_bits.c"

void main() {

ADCON0 = 0X00;
ADCON1 = 0X0F;
CMCON = 0X07;



while(1){
if( PORTA.F0 == 1 && PORTA.F1 == 0 && PORTA.F2 == 1 && PORTA.F3 == 0){
 PORTB = 0X01;
 }
 else {
 PORTB = 0X04;
 }



}

}
