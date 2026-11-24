// Subrutinas de tiempo
void main() {
// Configuracion de registros
ADCON0 = 0X0F;
OSCCON = 0XFF;

//Configuracion de puertos
TRISB = 0X00;


while (1)
{
 PORTB = 0XFF;
 DELAY_MS (1000000);
 PORTB = 0X00;
 DELAY_MS (1000000);


} //F W

}