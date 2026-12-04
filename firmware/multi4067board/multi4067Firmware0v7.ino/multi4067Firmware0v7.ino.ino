    /*
  RHIM FIRMWARE Ov7

This software allows managing and configuring the RHIM platform for tomography using 4067 multiplexers
this versions uses addr_protocol + iota() function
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
#define Status_GREEN 11            //Sets the RED LED pin


// Multi4067 pin definitions

#define HC_EN 23
#define HC_A0 26
#define HC_A1 27
#define HC_A2 24
#define HC_A3 25  

#define LC_EN 36
#define LC_A0 47
#define LC_A1 46
#define LC_A2 37
#define LC_A3 38  

#define HP_EN 28
#define HP_A0 31
#define HP_A1 32
#define HP_A2 29
#define HP_A3 30  

#define LP_EN 33
#define LP_A0 49
#define LP_A1 48
#define LP_A2 34
#define LP_A3 35  


// AD5933 definitions

#define cycles_base 15
#define cycles_multiplier 1
#define start_frequency 1000          // Modify this to set start frequency
#define cal_samples 1                 // Modify this to set # of samples to be measured for taking the average (works only for calibration.)

// Constant Variable Declarations
// Future work: Store arrays efficiently so that we can save memory space and increase a number of frequency increment
const int numofIncrement = 90;        // Modify this to set # of frequency increment. Limited to 90 due to the memory.
const double calResistance = 1000;   // Modify this to be matched to the value of calibration resistance
double gainF[numofIncrement+1];
double phShift[numofIncrement+1];
double impVal[numofIncrement+ 1];
double phVal[numofIncrement+ 1];
double Re[numofIncrement+ 1];
double Im[numofIncrement+ 1];
char state;
double temp;
byte pos_protocol=0;
char char_protocol,str_protocol[16]="1234000000000000",addr_protocol[5]="00000";


String dataString = ""; // string to be carried at SD CARD

#include "X9C10X.h"
#include "AD5933.h"
#include <Wire.h>           //library for the AD5933 interface
#include <SPI.h>            //library for the SD Card interface
#include <SD.h>             //library for the SD Card management

X9C10X pot(10000);  //  100KΩ  (ALT-234)

File protocolFile;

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


// config. mode of Multi4067 pins

  pinMode(HC_EN, OUTPUT);  
  pinMode(HC_A0, OUTPUT);  
  pinMode(HC_A1, OUTPUT);
  pinMode(HC_A2, OUTPUT);
  pinMode(HC_A3, OUTPUT);
  
  pinMode(LC_EN, OUTPUT);  
  pinMode(LC_A0, OUTPUT);  
  pinMode(LC_A1, OUTPUT);
  pinMode(LC_A2, OUTPUT);
  pinMode(LC_A3, OUTPUT);
  
  pinMode(HP_EN, OUTPUT);  
  pinMode(HP_A0, OUTPUT);  
  pinMode(HP_A1, OUTPUT);
  pinMode(HP_A2, OUTPUT);
  pinMode(HP_A3, OUTPUT);
  
  pinMode(LP_EN, OUTPUT);  
  pinMode(LP_A0, OUTPUT);  
  pinMode(LP_A1, OUTPUT);
  pinMode(LP_A2, OUTPUT);
  pinMode(LP_A3, OUTPUT);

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

// config. init of Multi4067 pins

  digitalWrite(HC_EN, LOW);  
  digitalWrite(HC_A0, LOW);  
  digitalWrite(HC_A1, LOW);
  digitalWrite(HC_A2, LOW);
  digitalWrite(HC_A3, LOW);
  
  digitalWrite(LC_EN, LOW);  
  digitalWrite(LC_A0, LOW);  
  digitalWrite(LC_A1, LOW);
  digitalWrite(LC_A2, LOW);
  digitalWrite(LC_A3, LOW);
  
  digitalWrite(HP_EN, LOW);  
  digitalWrite(HP_A0, LOW);  
  digitalWrite(HP_A1, LOW);
  digitalWrite(HP_A2, LOW);
  digitalWrite(HP_A3, LOW);
  
  digitalWrite(LP_EN, HIGH);  
  digitalWrite(LP_A0, HIGH);  
  digitalWrite(LP_A1, LOW);
  digitalWrite(LP_A2, HIGH);
  digitalWrite(LP_A3, HIGH);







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
  AD5933.setNumofIncrement(90);
  AD5933.setPGA(GAIN_1);
  AD5933.setRange(RANGE_3);
  AD5933.tempUpdate();

  // Automatic AD5933 Calibration upon boot
  
  Serial.print(F("Initializing the calibration routine..."));
  delay(200);
  digitalWrite(Cal_EN, HIGH);
  delay(200);
  AD5933.getGainFactorsSweep(calResistance,cal_samples, gainF, phShift);
  //printGainFactor();  // Check gain factor 
   delay(200);
  digitalWrite(Cal_EN, LOW);  
  delay(200);
  Serial.println(F(" Done"));
  delay(200);


// SDcard booting
delay(200);
Serial.print("Booting memory card...");

  if (!SD.begin(SDCard_CS)) {
    // Blink status for the failure in recording
    digitalWrite(Status_RED, HIGH);
    delay (100);
    digitalWrite(Status_RED, LOW);
    delay (100);
    digitalWrite(Status_RED, HIGH);
    delay (100);
    digitalWrite(Status_RED, LOW);
    Serial.println(" Fail");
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


  // Potenciometer test  

//  Serial.println();
//  Serial.print("X9C10X_LIB_VERSION: ");
//  Serial.println(X9C10X_LIB_VERSION);
//  Serial.println();
//  Serial.println(pot.getType());
//
//  delay(4000);
//  
//  pot.setPosition(0);   //  position
//  Serial.print("POS:\t0\t");
//  Serial.println(pot.getPosition());
//  Serial.print("VAL:\t\t");
//  Serial.print(pot.getOhm());
//  Serial.println(" Ω");
//  Serial.println();
//
//  delay(4000);
//  
//  pot.setPosition(50);
//  Serial.print("POS:\t50\t");
//  Serial.println(pot.getPosition());
//  Serial.print("VAL:\t\t");
//  Serial.print(pot.getOhm());
//  Serial.println(" Ω");
//  Serial.println();
//
//  delay(4000);
//  
//  pot.setPosition(110);
//  Serial.print("POS:\t110\t");
//  Serial.println(pot.getPosition());
//  Serial.print("VAL:\t\t");
//  Serial.print(pot.getOhm());
//  Serial.println(" Ω");
//  Serial.print("OHM:\t\t");
//  Serial.print(pot.getMaxOhm());
//  Serial.println(" Ω");
//  Serial.println();
//
//  pot.setPosition(0);
//  Serial.print("POS:\t0\t");
//  Serial.println(pot.getPosition());
//  Serial.print("VAL:\t\t");
//  Serial.print(pot.getOhm());
//  Serial.println(" Ω");
//  Serial.print("OHM:\t\t");
//  Serial.print(pot.getMaxOhm());
//  Serial.println(" Ω");
//  Serial.println();

Serial.println("Loading the electrode switching protocol...");
protocolFile = SD.open("protocol2.txt");
  if (protocolFile) {
    // read from the file until there's nothing else in it:
    while (protocolFile.available()) {
      Serial.write(protocolFile.read());
    }
    // close the file:
    protocolFile.close();
    Serial.println("");
    Serial.println("Electrode switching protocol successfully stored in ram memory");
  } else {
    // if the file didn't open, print an error:
    Serial.println("Error opening file protocol.txt");
  }

multi4067_protocol();

}

void loop() {
// record();  // //append a data string to SDcard 
  AD5933.tempUpdate();  // Update temperature without reading it in order to increase accuracy

 if(Serial.available()>0) {
      state = Serial.read();
      //FSM
      switch(state) {
        case 'A':  //Program Registers
          AD5933.tempUpdate();
          AD5933.setCtrMode(TEMP_MEASURE);
          delay(10);
          temp = AD5933.getTemperature();
          Serial.println(temp);
          delay(10);
          AD5933.setCtrMode(STAND_BY);
          break;
       
        case 'B':
        //  digitalWrite(Cal_EN, HIGH);  
          delay(2);
       //  while(1){
          AD5933.getComplexSweep(gainF, phShift, impVal, phVal, Re, Im);
          printImpedanceData();
      //   }
   //       digitalWrite(Cal_EN, LOW);  
          break;

      case 'I':
          Serial.println("subindo");
          pot_adj('u',10);
          Serial.println("subiu");

          break;

     case 'D':
          Serial.println("descendo");
          pot_adj('d',10);
          Serial.println("desceu");

          break;

          
      }
      Serial.flush();
    }


 //delay(5000);
}



// Print Impedance Data with 5 digits precision
void printImpedanceData(){
  int cfreq = start_frequency/1000;
  for(int i =0; i < numofIncrement+1; i++, cfreq++){
            Serial.println(cfreq);
            //Serial.println(F("kHz"));
            //Serial.print(F("|Z|="));
            Serial.println(impVal[i],5);
//            Serial.print(";");
//             Serial.print("\t");
            //Serial.print(F("Phi="));
            Serial.println(phVal[i],5);   // in Radian
//            Serial.print(";");
//             Serial.print("\t");
//            Serial.print(Re[i],2);
//            Serial.print(";");
//             Serial.print("\t");
//            Serial.print(Im[i],2);
//            Serial.print(";");
//             Serial.println("\t");
            delay(10);
   }
}



void record(){

  // check if SD card is present
// assembly the dataString
  for (int analogPin = 0; analogPin < 3; analogPin++) {
    int sensor = analogRead(analogPin);
    dataString += String(sensor);
    if (analogPin < 2) {
      dataString += ";";
    }
  }


  // open the file. note that only one file can be open at a time,
  // so you have to close this one before opening another.
  File dataFile = SD.open("records.txt", FILE_WRITE);

  // if the file is available, write to it:
  if (dataFile) {
    dataFile.println(dataString);
    dataFile.close();
    // print to the serial port too:
    Serial.println(dataString);

    // Blink status for the correct recording
    digitalWrite(Status_GREEN, HIGH);
    delay (100);
    digitalWrite(Status_GREEN, LOW);
   
  }
  // if the file isn't open, pop up an error:
  else {

    // Blink status for the failure in recording
    digitalWrite(Status_RED, HIGH);
    delay (100);
    digitalWrite(Status_RED, LOW);
  }
 
}



void pot_adj(char dir, int val){
  digitalWrite(DigitalRFB_CS, HIGH);
  
  if(dir=='u'){
    digitalWrite(DigitalRFB_UD, HIGH);
      }
   else{
    digitalWrite(DigitalRFB_UD, LOW);
   }

 for(int tmp=0;temp<val;tmp++){
    digitalWrite(DigitalRFB_INC, LOW);
    delay(10);
    digitalWrite(DigitalRFB_INC, HIGH);
    delay(10);  
 }
  
}


void multi4067_protocol(){

// disable all multiplexers
  digitalWrite(HC_EN, LOW);  
  digitalWrite(HC_A0, LOW);  
  digitalWrite(HC_A1, LOW);
  digitalWrite(HC_A2, LOW);
  digitalWrite(HC_A3, LOW);
  
  digitalWrite(LC_EN, LOW);  
  digitalWrite(LC_A0, LOW);  
  digitalWrite(LC_A1, LOW);
  digitalWrite(LC_A2, LOW);
  digitalWrite(LC_A3, LOW);
  
  digitalWrite(HP_EN, LOW);  
  digitalWrite(HP_A0, LOW);  
  digitalWrite(HP_A1, LOW);
  digitalWrite(HP_A2, LOW);
  digitalWrite(HP_A3, LOW);
  
  digitalWrite(LP_EN, LOW);  
  digitalWrite(LP_A0, LOW);  
  digitalWrite(LP_A1, LOW);
  digitalWrite(LP_A2, LOW);
  digitalWrite(LP_A3, LOW);

for(pos_protocol=0;pos_protocol<16;pos_protocol++){
  char_protocol=str_protocol[pos_protocol];

  addr_protocol[0]="0";
  addr_protocol[1]="0";
  addr_protocol[2]="0";
  addr_protocol[3]="0";
  
  switch(char_protocol){
     case '1':    //HC
     Serial.print("HC= ");
     Serial.print(pos_protocol);
     itoa(pos_protocol,addr_protocol,2);
     Serial.print(" ADDR= ");
     Serial.println(addr_protocol);


     if(addr_protocol[0]=='1')  digitalWrite(HC_A0, HIGH);
     if(addr_protocol[1]=='1')  digitalWrite(HC_A1, HIGH);
     if(addr_protocol[2]=='1')  digitalWrite(HC_A2, HIGH);
     if(addr_protocol[3]=='1')  digitalWrite(HC_A3, HIGH);
     break;

     case '2':    //LC
     Serial.print("LC= ");
     Serial.print(pos_protocol);
     itoa(pos_protocol,addr_protocol,2);
     Serial.print(" ADDR= ");
     Serial.println(addr_protocol);     
     if(addr_protocol[0]=='1')  digitalWrite(LC_A0, HIGH);
     if(addr_protocol[1]=='1')  digitalWrite(LC_A1, HIGH);
     if(addr_protocol[2]=='1')  digitalWrite(LC_A2, HIGH);
     if(addr_protocol[3]=='1')  digitalWrite(LC_A3, HIGH);
     break;

     case '3':    //HP
     Serial.print("HP= ");
     Serial.print(pos_protocol);
     itoa(pos_protocol,addr_protocol,2);
     Serial.print(" ADDR= ");
     Serial.println(addr_protocol);
     if(addr_protocol[0]=='1')  digitalWrite(HP_A0, HIGH);
     if(addr_protocol[1]=='1')  digitalWrite(HP_A1, HIGH);
     if(addr_protocol[2]=='1')  digitalWrite(HP_A2, HIGH);
     if(addr_protocol[3]=='1')  digitalWrite(HP_A3, HIGH);
     break;

     case '4':    //LP
     Serial.print("LP= ");
     Serial.print(pos_protocol);
     itoa(pos_protocol,addr_protocol,2);
     Serial.print(" ADDR= ");
     Serial.println(addr_protocol);
     if(addr_protocol[0]=='1')  digitalWrite(LP_A0, HIGH);
     if(addr_protocol[1]=='1')  digitalWrite(LP_A1, HIGH);
     if(addr_protocol[2]=='1')  digitalWrite(LP_A2, HIGH);
     if(addr_protocol[3]=='1')  digitalWrite(LP_A3, HIGH);
     break;
     
     default:
     break;
   }
  
  }
digitalWrite(HC_EN, HIGH);  
digitalWrite(LC_EN, HIGH);  
digitalWrite(HP_EN, HIGH);  
digitalWrite(LP_EN, HIGH);   
}
