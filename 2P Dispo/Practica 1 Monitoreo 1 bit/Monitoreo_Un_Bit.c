// Monitoreo de un bit
void main() {
// Configuracion registros
ADCON0 = 0X00;
ADCON1 = 0X0F;
CMCON = 0X07;

// Configuracion de puertos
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
 }// F IF
 else
 {
  PORTB = 0b00000001;
 }// F ELSE
 
} //F WHILE

}