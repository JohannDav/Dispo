// Pregunta PORTA = 0101
void main() {
//Configuracion de registros
ADCON0 = 0X00;
ADCON1 = 0X0F;
CMCON = 0X07;


// Configuracion de puertos
while(1){
if( PORTA.F0 == 1 && PORTA.F1 == 0 && PORTA.F2 == 1 && PORTA.F3 == 0){  // PORTA == 0b00000101 && 0b00001111
    PORTB = 0X01;
    }//FIN IF
    else {
         PORTB = 0X04;
         }



} //FIN WHILE

}//FIN MAIN