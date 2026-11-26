
void main() 
{
 //CONFIGURACION DE REGISTROS
 ADCON0 = 0X00;
 ADCON1 = 0X0F;
 CMCON = 0X07;
 
 //Configuracion de puertos
 TRISA = 0XFF;
 TRISB = 0X00;
 
 while(1)
 {
 
 switch(PORTA)
 {
  case 0:
       PORTB = 0X76; //H
       break;
       
  case 1:
       PORTB = 0X5C;//
       break;
       
  case 2:
       PORTB = 0X38;//L
       break;
  case 3:
       PORTB = 0X77; //A
       break;

  case 4:
       PORTB = 0X40; //-
       break;
  case 5:
       PORTB = 0X30; // I
       break;
       
  case 6:
       PORTB = 0X73; //P
       break;
       
  case 7:
       PORTB = 0X54; //n
       break;
       
  default:
          PORTB = 0X00;
          break;

  }
 }
}