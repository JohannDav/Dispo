// Ejemplo Subritunas de tiempo 1ms
void main() {
//Configuracion de registros
ADCON0 = 0X0F;
OSCCON = 0XFF;

//Configuracion de puertos
TRISB = 0X00;

while (1)
{
 PORTB = 0xFF;
 DELAY_MS (10);
 PORTB = 0X00;
 DELAY_MS (10);

} //Fin while

} //F Main