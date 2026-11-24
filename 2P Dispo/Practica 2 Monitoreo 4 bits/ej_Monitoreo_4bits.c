// EJ monitoreo 4 bits. PORTA = 0101 en PORTB = 01011001 y si es diferente mostrar en PORTB = 00010001.
void main() 
{
 // Configuraion registros
 ADCON0 = 0X00;
 ADCON1 = 0X0F;
 CMCON = 0X07;
 
 //Configuracon de puertos
 TRISA = 0XFF;
 TRISB = 0X00;
 TRISC = 0X00;
 TRISD = 0X00;
 TRISE = 0X00;
 
 while(1)
 {
  if(PORTA.F0 == 1 && PORTA.F1 == 0 && PORTA.F2 == 1 && PORTA.F3 == 0)
  {
   PORTB = 0b01011001;
  }
  else
  {
   PORTB = 0b00010001;
  }
  
 } // F while
 

} // F Main