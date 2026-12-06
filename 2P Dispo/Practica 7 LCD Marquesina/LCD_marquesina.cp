#line 1 "C:/Users/jdqg2/.ssh/Dispo/2P Dispo/Practica 7 LCD Marquesina/LCD_marquesina.c"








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






void main(void)
{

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


 Lcd_Out(1, 1, "No me repruebe");
 Lcd_Out(2, 1, "prometo no ejercer esto");

 Delay_ms(1000);


 while(1)
 {
 Lcd_Cmd(_LCD_SHIFT_LEFT);
 Delay_ms(350);
 }
}
