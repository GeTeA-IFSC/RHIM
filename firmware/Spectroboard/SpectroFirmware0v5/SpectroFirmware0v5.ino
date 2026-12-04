/*
  RHIM FIRMWARE-Spectroscopy 0v5
This software allows managing and configuring the RHIM platform. FOR AUTOMATIC MEASUREMENT AND DATA STORAGE
"p" starts the calibration routine
"A" return the AD5933 temperature
"B" return a array of impedance 
Ex:
1
1411.24121
0.00006
2
1426.89843
0.00955
3
1472.08386
0.02522
*/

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
int meas_count=0;  //counter of measurements since a reset

String dataString = ""; // string to be carried at SD CARD


#include "AD5933.h"
#include <Wire.h>           //library for the AD5933 interface
#include <SPI.h>            //library for the SD Card interface
#include <SD.h>             //library for the SD Card management


void setup() {
  meas_count=0;  //force zero counting
  // config. mode and init. of all pins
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

  Serial.begin(115200);  // start the native serial for output
  Wire.begin();        // join i2c bus (address optional for master)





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
  
  

  // Automatic Calibration upon boot
  Serial.println("Initializing the calibration routine");
  delay(200);
  digitalWrite(Cal_EN, HIGH);
  delay(200);
  AD5933.getGainFactorsSweep(calResistance,cal_samples, gainF, phShift);
  delay(200);
  digitalWrite(Cal_EN, LOW);  
  delay(200);
  
  Serial.println(F("Calibration Done!"));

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
  }
}

void loop() {

  delay(60000);

  AD5933.tempUpdate();  // Update temperature without reading it in order to increase accuracy
  AD5933.tempUpdate();  // Update temperature without reading it in order to increase accuracy

  AD5933.getComplexSweep(gainF, phShift, impVal, phVal, Re, Im);
//  printImpedanceData();
  record();

}



// Print Impedance Data with 5 digits precision
void printImpedanceData(){
  int cfreq = start_frequency/1000;
  for(int i =0; i < numofIncrement+1; i++, cfreq++){
            Serial.print(cfreq);
            Serial.print(";");
            Serial.print(impVal[i],4);
            Serial.print(";");
            Serial.print(phVal[i],4);   // in Radian
            Serial.print(";");
            Serial.print(Re[i],4);
            Serial.print(";");
            Serial.print(Im[i],4);
            Serial.print(";");
            delay(10);
   }
 Serial.println("");

}

void record(){
  dataString = String(meas_count);
  dataString += ";";
  
  int cfreq = start_frequency/1000;
  for(int i =0; i < numofIncrement+1; i++, cfreq++){
  
  dataString += String(cfreq);
  dataString += ";";
  dataString += String(impVal[i]);
  dataString += ";";  
  dataString += String(phVal[i]);
  dataString += ";";
  dataString += String(Re[i]);
  dataString += ";";
  dataString += String(Im[i]);
  dataString += ";";
  }
  meas_count++;
  
  File dataFile = SD.open("sp_recs.txt", FILE_WRITE);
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
