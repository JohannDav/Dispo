// Subrutinas de tiempo 1 seg
void main() {
// Configuracion de registros
ADCON0 = 0X0F;
OSCCON = 0XFF;

//Configuracion de puertos
TRISB = 0X00;


while (1)
{
 PORTB = 0XFF;
 DELAY_MS (1000);
 PORTB = 0X00;
 DELAY_MS (1000);


} //F W

}