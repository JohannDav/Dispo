// MOD Monitoreo 4 bits.
// Si en PORTA = /0101110 mostrar en PORTB = día de cumple, si PORTA es diferente, mostrar Mes de su cumple.

void main() 
{
 // Configuracion de registros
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
  if(PORTA.F0 == 0 && PORTA.F1 == 1 && PORTA.F2 == 1 && PORTA.F3 == 1 && PORTA.F4 == 0 && PORTA.F5 == 1 && PORTA.F6 == 0)
  {
   PORTB = 0b00001101;
  
  }// F IF
  else
  {
   PORTB = 0b00001000;
  }
  
 }// F w

} // Fin main