// MOD MOnitoreo 1 bit
void main() 
{
 // Configuracion registros
 ADCON0 = 0X00;
 ADCON1 = 0X0F;
 CMCON = 0X07;
 
 //Configuracion puertos
 TRISA = 0XFF;
 TRISB = 0X00;
 TRISC = 0X00;
 TRISD = 0X00;
 TRISE = 0X00;
 
 while(1)
 {
  if(PORTA.F4 == 0)
  {
   PORTB = 0b01001101;
  } //F IF
  else
  {
   PORTB = 0b01111100;
  } // F Else
 
 } //F WHILE


} //Fin Main