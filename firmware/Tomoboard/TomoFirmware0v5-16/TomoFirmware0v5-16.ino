    /*
  RHIM TOMO FIRMWARE Ov1

This software allows managing and configuring the RHIM platform for tomometry using the active electrodes approach
In this version the HW gets a switching protocol from a file (protocolTOMO.txt) and append all frames in the same file called records.txt 

A=HC
B=LC
C=HP
D=LP

*/

// Standard pin definitions
#define Bluetooth_EN 12     //Sets the Bluetooth Enable pin
#define Bluetooth_ST A0     //Sets the Bluetooth Status pin

#define DigitalRFB_UD 3     //Sets the Up/Down of the RFB digital potenciometer pin
#define DigitalRFB_INC 2    //Sets the increment of the RFB digital potenciometer pin
#define DigitalRFB_CS 5     //Sets the chip select of the RFB digital potenciometer pin

#define AD5933_VOUT A15     //Sets the Vout of the AD5933 pin
#define AD5933_MCLK 4       //Sets the Master Clock of the AD5933 pin
#define AD5933_VIN A15      //Sets the Vin of the AD5933 pin

#define SDCard_ST A15       //Sets the SD Card status pin
#define SDCard_CS 53        //Sets the SD Card Chip select pin

#define Gain_EN 6           //Sets the AD804 Gain Selector Enable pin
#define Gain_A0 7           //Sets the AD804 Gain Selector Address 0 pin
#define Gain_A1 8           //Sets the AD804 Gain Selector Address 1 pin

#define Cal_EN 9            //Sets the IN PIN (Enable) of the four ADG849 Calibration  pins

#define Status_RED 10            //Sets the RED LED pin
#define Status_GREEN 11          //Sets the RED LED pin


// Tomo pin definitions
#define L_LE1 19                // JUMPING A=19, B=18, C=17, D=16
#define L_LE2 22                // JUMPING A=25, B=24, C=23, D=22

#define EN1_9 26                
#define EN2_10 27                
#define EN3_11 28                
#define EN4_12 29                
#define EN5_13 30                
#define EN6_14 31                
#define EN7_15 32                
#define EN8_16 33                

#define AA1_9 34                
#define AA2_10 35                
#define AA3_11 36                
#define AA4_12 37                
#define AA5_13 38                
#define AA6_14 39                
#define AA7_15 40                
#define AA8_16 41                

#define AB1_9 42                
#define AB2_10 43                
#define AB3_11 44                
#define AB4_12 45                
#define AB5_13 46                
#define AB6_14 47                
#define AB7_15 48                
#define AB8_16 49                


// AD5933 definitions
#define cycles_base 15
#define cycles_multiplier 1
#define start_frequency 10000          // Modify this to set start frequency
#define cal_samples 1                 // Modify this to set # of samples to be measured for taking the average (works only for calibration.)


// Constant Variable Declarations
// Future work: Store arrays efficiently so that we can save memory space and increase a number of frequency increment
const int numofIncrement = 1;        // Modify this to set # of frequency increment. Limited to 90 due to the memory.
const double calResistance = 1000;   // Modify this to be matched to the value of calibration resistance
double gainF[numofIncrement+1];
double phShift[numofIncrement+1];
double impVal[numofIncrement+ 1];
double phVal[numofIncrement+ 1];
double Re[numofIncrement+ 1];
double Im[numofIncrement+ 1];
char state;
double temp;
int flag_inf=0;

double impArray[10], phArray[10], ReArray[10], ImArray[10], impAVG, phAVG, ReAVG, ImAVG;


String dataString = ""; // string to be carried at SD CARD
String newLine;
int protocolLine=0;
int timeSwitching=2;
int timeStamp=20000;



#include "X9C10X.h"
#include "AD5933.h"
#include <Wire.h>           //library for the AD5933 interface
#include <SPI.h>            //library for the SD Card interface
#include <SD.h>             //library for the SD Card management

X9C10X pot(10000);  //  100KΩ  (ALT-234)
File protocolFile;
File dataFile;

void setup() {

// config. mode of standard pins
  pinMode(Bluetooth_EN, OUTPUT);
//  pinMode(Bluetooth_ST, INPUT);
  pinMode(DigitalRFB_UD, OUTPUT);
  pinMode(DigitalRFB_INC, OUTPUT);
  pinMode(DigitalRFB_CS, OUTPUT);
  pinMode(AD5933_MCLK, INPUT);    //disabling by high impedance
  pinMode(SDCard_ST, INPUT);    
  pinMode(Gain_EN, OUTPUT);  
  pinMode(Gain_A0, OUTPUT);  
  pinMode(Gain_A1, OUTPUT);  
  pinMode(Cal_EN, OUTPUT);  
  pinMode(Status_RED, OUTPUT);  
  pinMode(Status_GREEN, OUTPUT);  

// config. mode of TOMO pins
  pinMode(L_LE1, OUTPUT);  
  pinMode(L_LE2, OUTPUT);

  pinMode(EN1_9, OUTPUT);  
  pinMode(EN2_10, OUTPUT);  
  pinMode(EN3_11, OUTPUT);
  pinMode(EN4_12, OUTPUT);
  pinMode(EN5_13, OUTPUT);
  pinMode(EN6_14, OUTPUT);
  pinMode(EN7_15, OUTPUT);
  pinMode(EN8_16, OUTPUT);

  pinMode(AA1_9, OUTPUT);  
  pinMode(AA2_10, OUTPUT);  
  pinMode(AA3_11, OUTPUT);
  pinMode(AA4_12, OUTPUT);
  pinMode(AA5_13, OUTPUT);
  pinMode(AA6_14, OUTPUT);
  pinMode(AA7_15, OUTPUT);
  pinMode(AA8_16, OUTPUT);

  pinMode(AB1_9, OUTPUT);  
  pinMode(AB2_10, OUTPUT);  
  pinMode(AB3_11, OUTPUT);
  pinMode(AB4_12, OUTPUT);
  pinMode(AB5_13, OUTPUT);
  pinMode(AB6_14, OUTPUT);
  pinMode(AB7_15, OUTPUT);
  pinMode(AB8_16, OUTPUT);

  
// config. init of standard pins  
  digitalWrite(Bluetooth_EN, LOW);
  digitalWrite(DigitalRFB_UD, LOW);
  digitalWrite(DigitalRFB_INC, LOW);
  digitalWrite(DigitalRFB_CS, HIGH);
  digitalWrite(Gain_EN, LOW);
  digitalWrite(Gain_A0, LOW);
  digitalWrite(Gain_A1, LOW);
  digitalWrite(Cal_EN, LOW);
  digitalWrite(Status_RED, LOW);
  digitalWrite(Status_GREEN, LOW);


// config. init of TOMO pins

  digitalWrite(L_LE1, LOW);  
  digitalWrite(L_LE2, LOW);
  digitalWrite(EN1_9, LOW);  
  digitalWrite(EN2_10, LOW);  
  digitalWrite(EN3_11, LOW);
  digitalWrite(EN4_12, LOW);
  digitalWrite(EN5_13, LOW);
  digitalWrite(EN6_14, LOW);
  digitalWrite(EN7_15, LOW);
  digitalWrite(EN8_16, LOW);
  delay(timeSwitching);
  digitalWrite(L_LE1, HIGH);  
  digitalWrite(L_LE2, HIGH);
  delay(timeSwitching);
  digitalWrite(L_LE1, LOW);  
  digitalWrite(L_LE2, LOW);
  delay(timeSwitching);  

  Serial.begin(115200);  // start the native serial for output
  Wire.begin();        // join i2c bus (address optional for master)
 // pot.begin(DigitalRFB_INC, DigitalRFB_UD, DigitalRFB_CS);  //  pulse, direction, select

 // Basic AD5933 register setup commands
  //setByte(0x81, 0x18); // Reset & Use Ext. Clock - 0001 1000
  AD5933.setExtClock(false);
  AD5933.resetAD5933();
  AD5933.setStartFreq(start_frequency);
  AD5933.setSettlingCycles(cycles_base, cycles_multiplier);
  AD5933.setStepSize(1000);
  AD5933.setNumofIncrement(1);
  AD5933.setPGA(GAIN_1);
  AD5933.setRange(RANGE_3);
  AD5933.tempUpdate();

  // Automatic AD5933 Calibration upon boot
  Serial.print(F("Initializing the calibration routine..."));
  delay(200);
  digitalWrite(Cal_EN, HIGH);
  delay(200);
  AD5933.getGainFactorsSweep(calResistance,cal_samples, gainF, phShift);
  delay(200);
  digitalWrite(Cal_EN, LOW);  
  delay(200);
  Serial.println(F(" Done"));
  delay(200);

  // SDcard booting
  delay(200);
  Serial.print("Booting memory card...");
  if (!SD.begin(SDCard_CS)) {
    digitalWrite(Status_RED, HIGH);
    delay (100);
    digitalWrite(Status_RED, LOW);
    delay (100);
    digitalWrite(Status_RED, HIGH);
    delay (100);
    digitalWrite(Status_RED, LOW);
    Serial.println(" Fail");
     digitalWrite(Status_RED, HIGH);

    return;
  }
  digitalWrite(Status_RED, HIGH);
  digitalWrite(Status_GREEN, HIGH);
  delay (200);
  digitalWrite(Status_RED, LOW);
  digitalWrite(Status_GREEN, LOW);
  delay (200);
  digitalWrite(Status_RED, HIGH);
  digitalWrite(Status_GREEN, HIGH);
  delay (200);
  digitalWrite(Status_RED, LOW);
  digitalWrite(Status_GREEN, LOW);
  Serial.println(" Done");
//  

  Serial.println("Waiting a character 'B' to start the iteration.");


}

void loop() {
  AD5933.tempUpdate();  // Update temperature without reading it in order to increase accuracy
  AD5933.tempUpdate();  // Update temperature without reading it in order to increase accuracy
  AD5933.tempUpdate();  // Update temperature without reading it in order to increase accuracy
  AD5933.tempUpdate();  // Update temperature without reading it in order to increase accuracy
if(Serial.available()>0) {
      if(Serial.read()=='B'){
        while(Serial.available())Serial.read(); // limpa o buffer logodepois de receber um caractere 
        takeIteration();
        Serial.flush();

      }
    }

  
//  takeIteration();
//  delay(timeStamp);

}
  

void takeIteration(){
  digitalWrite(Status_GREEN, HIGH);
  Serial.print("Taking a new iteration. Switching interval= ");
  Serial.print(timeSwitching);
  Serial.println("mS.");
  delay(1000);

while(protocolLine<208){  
  protocolFile = SD.open("prt_tomo.txt");
    if (protocolFile) {
      protocolFile.seek(protocolLine * 18);
      newLine = protocolFile.readStringUntil('\r');
      protocolFile.close();    
    }


  Serial.println(newLine);

      
  tomo_protocol(newLine);
  protocolLine++;
}
  Serial.print("Iteration completed. Waiting for the next measurement (");
  Serial.print(timeStamp/1000);
  Serial.println("s)...");
  protocolLine=0;
  digitalWrite(Status_GREEN, LOW);
  return;
  
}


void tomo_protocol(String protocolString){

//  Serial.print("New protocol line: ");
//  Serial.print (protocolLine);
//  
// disable all multiplexers

  digitalWrite(L_LE1, LOW);  
  digitalWrite(L_LE2, LOW);
  delay(timeSwitching);
  digitalWrite(EN1_9,  LOW);  
  digitalWrite(EN2_10, LOW);  
  digitalWrite(EN3_11, LOW);
  digitalWrite(EN4_12, LOW);
  digitalWrite(EN5_13, LOW);
  digitalWrite(EN6_14, LOW);
  digitalWrite(EN7_15, LOW);
  digitalWrite(EN8_16, LOW);

  digitalWrite(AA1_9,  LOW);  
  digitalWrite(AA2_10, LOW);  
  digitalWrite(AA3_11, LOW);
  digitalWrite(AA4_12, LOW);
  digitalWrite(AA5_13, LOW);
  digitalWrite(AA6_14, LOW);
  digitalWrite(AA7_15, LOW);
  digitalWrite(AA8_16, LOW);

  digitalWrite(AB1_9,  LOW);  
  digitalWrite(AB2_10, LOW);  
  digitalWrite(AB3_11, LOW);
  digitalWrite(AB4_12, LOW);
  digitalWrite(AB5_13, LOW);
  digitalWrite(AB6_14, LOW);
  digitalWrite(AB7_15, LOW);
  digitalWrite(AB8_16, LOW);

  delay(timeSwitching);
  digitalWrite(L_LE1, HIGH);  
  digitalWrite(L_LE2, HIGH);
  delay(timeSwitching);
  digitalWrite(L_LE1, LOW);  
  digitalWrite(L_LE2, LOW);
  delay(timeSwitching);


  for(int pos_protocol=1;pos_protocol<16;pos_protocol++){
  char char_protocol=protocolString[pos_protocol];

     if(char_protocol=='A'&&pos_protocol==0){
      digitalWrite(AA1_9, HIGH);    
      digitalWrite(AB1_9, LOW); 
      digitalWrite(EN1_9, HIGH); 
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN1_9, LOW);   
    }
    if(char_protocol=='A'&&pos_protocol==1){
      digitalWrite(AA2_10, HIGH);    
      digitalWrite(AB2_10, LOW); 
      digitalWrite(EN2_10, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN2_10, LOW);  
    }
    if(char_protocol=='A'&&pos_protocol==2){
      digitalWrite(AA3_11, HIGH);    
      digitalWrite(AB3_11, LOW); 
      digitalWrite(EN3_11, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN3_11, LOW);  
     }
    if(char_protocol=='A'&&pos_protocol==3){
      digitalWrite(AA4_12, HIGH);    
      digitalWrite(AB4_12, LOW); 
      digitalWrite(EN4_12, HIGH);   
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN4_12, LOW);  
     }
    if(char_protocol=='A'&&pos_protocol==4){
      digitalWrite(AA5_13, HIGH);    
      digitalWrite(AB5_13, LOW); 
      digitalWrite(EN5_13, HIGH);   
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN5_13, LOW);  
    }   
    if(char_protocol=='A'&&pos_protocol==5){
      digitalWrite(AA6_14, HIGH);    
      digitalWrite(AB6_14, LOW); 
      digitalWrite(EN6_14, HIGH);   
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN6_14, LOW);  
    }
    if(char_protocol=='A'&&pos_protocol==6){
      digitalWrite(AA7_15, HIGH);    
      digitalWrite(AB7_15, LOW); 
      digitalWrite(EN7_15, HIGH);   
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN7_15, LOW);  
    }   
    if(char_protocol=='A'&&pos_protocol==7){
      digitalWrite(AA8_16, HIGH);    
      digitalWrite(AB8_16, LOW);
      digitalWrite(EN8_16, HIGH);   
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN8_16, LOW);  
    }
 
 // Se for B
 
    if(char_protocol=='B'&&pos_protocol==0){
      digitalWrite(AA1_9, LOW);    
      digitalWrite(AB1_9, LOW); 
      digitalWrite(EN1_9, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN1_9, LOW);  
    }
    if(char_protocol=='B'&&pos_protocol==1){
      digitalWrite(AA2_10, LOW);    
      digitalWrite(AB2_10, LOW);
      digitalWrite(EN2_10, HIGH); 
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN2_10, LOW);  
    }
    if(char_protocol=='B'&&pos_protocol==2){
      digitalWrite(AA3_11, LOW);    
      digitalWrite(AB3_11, LOW); 
      digitalWrite(EN3_11, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN3_11, LOW);  
    }
    if(char_protocol=='B'&&pos_protocol==3){
      digitalWrite(AA4_12, LOW);    
      digitalWrite(AB4_12, LOW);
      digitalWrite(EN4_12, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN4_12, LOW);  
    }
    if(char_protocol=='B'&&pos_protocol==4){
      digitalWrite(AA5_13, LOW);    
      digitalWrite(AB5_13, LOW); 
      digitalWrite(EN5_13, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN5_13, LOW);  
    }
    if(char_protocol=='B'&&pos_protocol==5){
      digitalWrite(AA6_14, LOW);    
      digitalWrite(AB6_14, LOW); 
      digitalWrite(EN6_14, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN6_14, LOW);  
    }
    if(char_protocol=='B'&&pos_protocol==6){
      digitalWrite(AA7_15, LOW);    
      digitalWrite(AB7_15, LOW); 
      digitalWrite(EN7_15, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN7_15, LOW);  
    }
    if(char_protocol=='B'&&pos_protocol==7){
      digitalWrite(AA8_16, LOW);    
      digitalWrite(AB8_16, LOW);
      digitalWrite(EN8_16, HIGH);   
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN8_16, LOW);  
    }

   // Se for C
   
    if(char_protocol=='C'&&pos_protocol==0){
      digitalWrite(AA1_9, HIGH);    
      digitalWrite(AB1_9, HIGH); 
      digitalWrite(EN1_9, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN1_9, LOW);  
    }
    if(char_protocol=='C'&&pos_protocol==1){
      digitalWrite(AA2_10, HIGH);    
      digitalWrite(AB2_10, HIGH);
      digitalWrite(EN2_10, HIGH);   
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN2_10, LOW);  
    }
    if(char_protocol=='C'&&pos_protocol==2){
      digitalWrite(AA3_11, HIGH);    
      digitalWrite(AB3_11, HIGH); 
      digitalWrite(EN3_11, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN3_11, LOW);  
    }
    if(char_protocol=='C'&&pos_protocol==3){
      digitalWrite(AA4_12, HIGH);    
      digitalWrite(AB4_12, HIGH);
      digitalWrite(EN4_12, HIGH);   
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN4_12, LOW);  
    }
    if(char_protocol=='C'&&pos_protocol==4){
      digitalWrite(AA5_13, HIGH);    
      digitalWrite(AB5_13, HIGH); 
      digitalWrite(EN5_13, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN5_13, LOW);  
    } 
    if(char_protocol=='C'&&pos_protocol==5){
      digitalWrite(AA6_14, HIGH);    
      digitalWrite(AB6_14, HIGH); 
      digitalWrite(EN6_14, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN6_14, LOW);  
    }
    if(char_protocol=='C'&&pos_protocol==6){
      digitalWrite(AA7_15, HIGH);    
      digitalWrite(AB7_15, HIGH); 
      digitalWrite(EN7_15, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN7_15, LOW);  
    }  
    if(char_protocol=='C'&&pos_protocol==7){
      digitalWrite(AA8_16, HIGH);    
      digitalWrite(AB8_16, HIGH);
      digitalWrite(EN8_16, HIGH);   
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN8_16, LOW);  
    }
    
// Se for D

    if(char_protocol=='D'&&pos_protocol==0){
      digitalWrite(AA1_9, LOW);    
      digitalWrite(AB1_9, HIGH); 
      digitalWrite(EN1_9, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN1_9, LOW);  
    }
    if(char_protocol=='D'&&pos_protocol==1){
      digitalWrite(AA2_10, LOW);    
      digitalWrite(AB2_10, HIGH);
      digitalWrite(EN2_10, HIGH); 
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN2_10, LOW);  
    }
    if(char_protocol=='D'&&pos_protocol==2){
      digitalWrite(AA3_11, LOW);    
      digitalWrite(AB3_11, HIGH); 
      digitalWrite(EN3_11, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN3_11, LOW);  
    } 
    if(char_protocol=='D'&&pos_protocol==3){
      digitalWrite(AA4_12, LOW);    
      digitalWrite(AB4_12, HIGH);
      digitalWrite(EN4_12, HIGH);   
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN4_12, LOW);  
    }
    if(char_protocol=='D'&&pos_protocol==4){
      digitalWrite(AA5_13, LOW);    
      digitalWrite(AB5_13, HIGH); 
      digitalWrite(EN5_13, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN5_13, LOW);  
    }
    if(char_protocol=='D'&&pos_protocol==5){
      digitalWrite(AA6_14, LOW);    
      digitalWrite(AB6_14, HIGH); 
      digitalWrite(EN6_14, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN6_14, LOW);  
    }
    if(char_protocol=='D'&&pos_protocol==6){
      digitalWrite(AA7_15, LOW);    
      digitalWrite(AB7_15, HIGH); 
      digitalWrite(EN7_15, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN7_15, LOW);  
    }
    if(char_protocol=='D'&&pos_protocol==7){
      digitalWrite(AA8_16, LOW);    
      digitalWrite(AB8_16, HIGH);
      digitalWrite(EN8_16, HIGH);  
      delay(timeSwitching); 
      digitalWrite(L_LE1, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE1, LOW); 
      digitalWrite(EN8_16, LOW);  
    }




    
// Se for A
    if(char_protocol=='A'&&pos_protocol==8){
      digitalWrite(AA1_9, HIGH);    
      digitalWrite(AB1_9, LOW); 
      digitalWrite(EN1_9, HIGH);   
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN1_9, LOW);  
     }
    if(char_protocol=='A'&&pos_protocol==9){
      digitalWrite(AA2_10, HIGH);    
      digitalWrite(AB2_10, LOW); 
      digitalWrite(EN2_10, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN2_10, LOW);  
    }
    if(char_protocol=='A'&&pos_protocol==10){
      digitalWrite(AA3_11, HIGH);    
      digitalWrite(AB3_11, LOW); 
      digitalWrite(EN3_11, HIGH);   
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN3_11, LOW);  
     }
    if(char_protocol=='A'&&pos_protocol==11){
      digitalWrite(AA4_12, HIGH);    
      digitalWrite(AB4_12, LOW); 
      digitalWrite(EN4_12, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN4_12, LOW);  
     }
    if(char_protocol=='A'&&char_protocol=='A'&&pos_protocol==12){
      digitalWrite(AA5_13, HIGH);    
      digitalWrite(AB5_13, LOW); 
      digitalWrite(EN5_13, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN5_13, LOW);  
    }   
    if(char_protocol=='A'&&pos_protocol==13){
      digitalWrite(AA6_14, HIGH);    
      digitalWrite(AB6_14, LOW); 
      digitalWrite(EN6_14, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN6_14, LOW);  
    }
    if(char_protocol=='A'&&pos_protocol==14){
      digitalWrite(AA7_15, HIGH);    
      digitalWrite(AB7_15, LOW); 
      digitalWrite(EN7_15, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN7_15, LOW);  
    }   
    if(char_protocol=='A'&&pos_protocol==15){
      digitalWrite(AA8_16, HIGH);    
      digitalWrite(AB8_16, LOW);
      digitalWrite(EN8_16, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN8_16, LOW);  
    }

//Se for B

    if(char_protocol=='B'&&pos_protocol==8){
      digitalWrite(AA1_9, LOW);    
      digitalWrite(AB1_9, LOW); 
      digitalWrite(EN1_9, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN1_9, LOW);  
    }
    if(char_protocol=='B'&&pos_protocol==9){
      digitalWrite(AA2_10, LOW);    
      digitalWrite(AB2_10, LOW);
      digitalWrite(EN2_10, HIGH);   
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN2_10, LOW);  
    }
    if(char_protocol=='B'&&pos_protocol==10){
      digitalWrite(AA3_11, LOW);    
      digitalWrite(AB3_11, LOW); 
      digitalWrite(EN3_11, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN3_11, LOW);  
    }
    if(char_protocol=='B'&&pos_protocol==11){
      digitalWrite(AA4_12, LOW);    
      digitalWrite(AB4_12, LOW);
      digitalWrite(EN4_12, HIGH);     
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN4_12, LOW);  
    }
    if(char_protocol=='B'&&pos_protocol==12){
      digitalWrite(AA5_13, LOW);    
      digitalWrite(AB5_13, LOW); 
      digitalWrite(EN5_13, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN5_13, LOW);  
    }
    if(char_protocol=='B'&&pos_protocol==13){
      digitalWrite(AA6_14, LOW);    
      digitalWrite(AB6_14, LOW); 
      digitalWrite(EN6_14, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN6_14, LOW);  
    }
    if(char_protocol=='B'&&pos_protocol==14){
      digitalWrite(AA7_15, LOW);    
      digitalWrite(AB7_15, LOW); 
      digitalWrite(EN7_15, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN7_15, LOW);  
    }
    if(char_protocol=='B'&&pos_protocol==15){
      digitalWrite(AA8_16, LOW);    
      digitalWrite(AB8_16, LOW);
      digitalWrite(EN8_16, HIGH);     
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN8_16, LOW);  
    }

// Se for C

    if(char_protocol=='C'&&pos_protocol==8){
      digitalWrite(AA1_9, HIGH);    
      digitalWrite(AB1_9, HIGH); 
      digitalWrite(EN1_9, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN1_9, LOW);  
    }
    if(char_protocol=='C'&&pos_protocol==9){
      digitalWrite(AA2_10, HIGH);    
      digitalWrite(AB2_10, HIGH);
      digitalWrite(EN2_10, HIGH);     
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN2_10, LOW);  
    }
    if(char_protocol=='C'&&pos_protocol==10){
      digitalWrite(AA3_11, HIGH);    
      digitalWrite(AB3_11, HIGH); 
      digitalWrite(EN3_11, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN3_11, LOW);  
    }
    if(char_protocol=='C'&&pos_protocol==11){
      digitalWrite(AA4_12, HIGH);    
      digitalWrite(AB4_12, HIGH);
      digitalWrite(EN4_12, HIGH);     
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN4_12, LOW);  
    }
    if(char_protocol=='C'&&pos_protocol==12){
      digitalWrite(AA5_13, HIGH);    
      digitalWrite(AB5_13, HIGH); 
      digitalWrite(EN5_13, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN5_13, LOW);  
    } 
    if(char_protocol=='C'&&pos_protocol==13){
      digitalWrite(AA6_14, HIGH);    
      digitalWrite(AB6_14, HIGH); 
      digitalWrite(EN6_14, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN6_14, LOW);  
    }
    if(char_protocol=='C'&&pos_protocol==14){
      digitalWrite(AA7_15, HIGH);    
      digitalWrite(AB7_15, HIGH); 
      digitalWrite(EN7_15, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN7_15, LOW);  
    }  
    if(char_protocol=='C'&&pos_protocol==15){
      digitalWrite(AA8_16, HIGH);    
      digitalWrite(AB8_16, HIGH);
      digitalWrite(EN8_16, HIGH);     
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN8_16, LOW);  
    }

// Se for D

    if(char_protocol=='D'&&pos_protocol==8){
      digitalWrite(AA1_9, LOW);    
      digitalWrite(AB1_9, HIGH); 
      digitalWrite(EN1_9, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN1_9, LOW);  
    }
    if(char_protocol=='D'&&pos_protocol==9){
      digitalWrite(AA2_10, LOW);    
      digitalWrite(AB2_10, HIGH);
      digitalWrite(EN2_10, HIGH);   
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN2_10, LOW);  
    }
    if(char_protocol=='D'&&pos_protocol==10){
      digitalWrite(AA3_11, LOW);    
      digitalWrite(AB3_11, HIGH); 
      digitalWrite(EN3_11, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN3_11, LOW);  
    } 
    if(char_protocol=='D'&&pos_protocol==11){
      digitalWrite(AA4_12, LOW);    
      digitalWrite(AB4_12, HIGH);
      digitalWrite(EN4_12, HIGH);     
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN4_12, LOW);  
    }
    if(char_protocol=='D'&&pos_protocol==12){
      digitalWrite(AA5_13, LOW);    
      digitalWrite(AB5_13, HIGH); 
      digitalWrite(EN5_13, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN5_13, LOW);  
    }
    if(char_protocol=='D'&&pos_protocol==13){
      digitalWrite(AA6_14, LOW);    
      digitalWrite(AB6_14, HIGH); 
      digitalWrite(EN6_14, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN6_14, LOW);  
    }
    if(char_protocol=='D'&&pos_protocol==14){
      digitalWrite(AA7_15, LOW);    
      digitalWrite(AB7_15, HIGH); 
      digitalWrite(EN7_15, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN7_15, LOW);  
    }
    if(char_protocol=='D'&&pos_protocol==15){
      digitalWrite(AA8_16, LOW);    
      digitalWrite(AB8_16, HIGH);
      digitalWrite(EN8_16, HIGH);    
      delay(timeSwitching); 
      digitalWrite(L_LE2, HIGH);
      delay(timeSwitching);
      digitalWrite(L_LE2, LOW); 
      digitalWrite(EN8_16, LOW);  
    }

}





 

 for(int i=0;i<5;i++){
      AD5933.tempUpdate();  // Update temperature without reading it in order to increase accuracy
      AD5933.getComplexSweep(gainF, phShift, impVal, phVal, Re, Im);
      impArray[i]=impVal[1];
      phArray[i]=phVal[1];
      ReArray[i]=Re[1];
      ImArray[i]=Im[1];    
  }

   while(!Serial.available());
          Serial.read(); 
          Serial.flush();





  impAVG=0;
  for(int i=0;i<5;i++){
    impAVG=impAVG+impArray[i];
    delay(timeSwitching);

  }
  impAVG=impAVG/5;

  phAVG=0;
  for(int i=0;i<5;i++){
    phAVG=phAVG+phArray[i];
  }
  phAVG=phAVG/5;
 
  ReAVG=0;
  for(int i=0;i<5;i++){
    ReAVG=ReAVG+ReArray[i];
  }
  ReAVG=ReAVG/5;
  
  ImAVG=0;
  for(int i=0;i<5;i++){
    ImAVG=ImAVG+ImArray[i];
  }
  ImAVG=ImAVG/5;

  sendImpedanceData();

  record(impAVG, phAVG, ReAVG, ImAVG);


  //latch_disabler();

  return;
}


void record(float module, float phase, float real, float imag){
  
  dataString = String(module);
  dataString += ";";
  dataString += String(phase);
  dataString += ";";
  dataString += String(real);
  dataString += ";";
  dataString += String(imag);

  File dataFile = SD.open("records.txt", FILE_WRITE);

  // if the file is available, write to it:
  if (dataFile) {
    dataFile.println(dataString);
    dataFile.close();
    // print to the serial port too:

   }
  // if the file isn't open, pop up an error:
  else {

    // Blink status for the failure in recording
    digitalWrite(Status_RED, HIGH);
    delay (100);
    digitalWrite(Status_RED, LOW);
  }
}

// Print Impedance Data with 5 digits precision
void sendImpedanceData(){
            Serial.print(impAVG,2);
            Serial.print(";");
            Serial.print("\t");
            Serial.print(phAVG,2);   // in Radian
            Serial.print(";");
            Serial.print("\t");
            Serial.print(ReAVG,2);
            Serial.print(";");
            Serial.print("\t");
            Serial.print(ImAVG,2);
            Serial.print(";");
            Serial.println("\t");
 
   }

void latch_disabler(){
  digitalWrite(EN1_9,  LOW);  
  digitalWrite(EN2_10, LOW);  
  digitalWrite(EN3_11, LOW);
  digitalWrite(EN4_12, LOW);
  digitalWrite(EN5_13, LOW);
  digitalWrite(EN6_14, LOW);
  digitalWrite(EN7_15, LOW);
  digitalWrite(EN8_16, LOW);
  delay(timeSwitching);
  digitalWrite(L_LE1, HIGH);
  digitalWrite(L_LE2, HIGH);
  delay(timeSwitching);
  digitalWrite(L_LE1, LOW);  
  digitalWrite(L_LE2, LOW);  
  delay(timeSwitching);
}
  




//void pot_adj(char dir, int val){
//  digitalWrite(DigitalRFB_CS, HIGH);
//  
//  if(dir=='u'){
//    digitalWrite(DigitalRFB_UD, HIGH);
//      }
//   else{
//    digitalWrite(DigitalRFB_UD, LOW);
//   }
//
// for(int tmp=0;temp<val;tmp++){
//    digitalWrite(DigitalRFB_INC, LOW);
//    delay(10);
//    digitalWrite(DigitalRFB_INC, HIGH);
//    delay(10);  
// }
//  
//}
