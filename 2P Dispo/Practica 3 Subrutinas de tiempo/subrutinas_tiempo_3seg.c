// Subrutinas de tiempo 3 segundos d
void main() 
{
 // Configuracion de registros
 ADCON0 = 0b00001111;
 OSCCON = 0XFF;
 
 //Configuracion de puertos
 TRISB = 0X00;
 
 while(1)
 {
  PORTB = 0XFF;
  DELAY_MS (3000);
  PORTB = 0X00;
  DELAY_MS (3000);
  
 }


}// F Main