#line 1 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/Practica 6 LCD Animacion/LCD_animacion.c"
#line 12 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/Practica 6 LCD Animacion/LCD_animacion.c"
sbit LCD_RS at LATD0_bit;
sbit LCD_EN at LATD1_bit;

sbit LCD_D4 at LATD4_bit;
sbit LCD_D5 at LATD5_bit;
sbit LCD_D6 at LATD6_bit;
sbit LCD_D7 at LATD7_bit;



sbit LCD_RS_Direction at TRISD0_bit;
sbit LCD_EN_Direction at TRISD1_bit;

sbit LCD_D4_Direction at TRISD4_bit;
sbit LCD_D5_Direction at TRISD5_bit;
sbit LCD_D6_Direction at TRISD6_bit;
sbit LCD_D7_Direction at TRISD7_bit;






const char caracter[8] = {
 0x1F,
 0x10,
 0x1F,
 0x04,
 0x1F,
 0x04,
 0x11,
 0x00
};






void main(void)
{
 int i;


 ADCON0 = 0x00;
 ADCON1 = 0x0F;
 CMCON = 0x07;
 OSCCON = 0xFF;


 TRISD = 0x00;
 LATD = 0x00;


 Delay_ms(50);
 Lcd_Init();

 Lcd_Cmd(_LCD_CLEAR);
 Lcd_Cmd(_LCD_CURSOR_OFF);


 Lcd_Cmd(0x40);

 for(i = 0; i < 8; i++)
 {
 Lcd_Chr_CP(caracter[i]);
 }





 while(1)
 {



 for(i = 1; i <= 16; i++)
 {
 Lcd_Chr(1, i, 0);

 Delay_ms(500);

 Lcd_Chr(1, i, ' ');
 }




 for(i = 16; i >= 1; i--)
 {
 Lcd_Chr(2, i, 0);

 Delay_ms(500);

 Lcd_Chr(2, i, ' ');
 }

 Delay_ms(500);
 }
}
