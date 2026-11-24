void main() {
ADCON0 = 0X00;
ADCON1 = 0X0F;
CMCON = 0X07;

// Configuracion de puertos
TRISA = 0XFF;
TRISB = 0X00;
TRISC = 0X00;
TRISD = 0X00;
TRISE = 0X00;

//Ciclo
while(1){
if(PORTA.F0 == 1){
     PORTB = 0b10101010; // 0XAA
            
}
else{
     PORTB = 0b01010101; // 0X55
}

}

}