/*
  RHIM FIRMWARE Ov1

This software allows managing and configuring the RHIM platform.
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



#include <SPI.h>
#include <SD.h>

void setup() {
  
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
  digitalWrite(DigitalRFB_CS, LOW);
  digitalWrite(Gain_EN, LOW);
  digitalWrite(Gain_A0, LOW);
  digitalWrite(Gain_A1, LOW);
  digitalWrite(Cal_EN, LOW);
  digitalWrite(Status_RED, LOW);
  digitalWrite(Status_GREEN, LOW);
  Serial.begin(9600);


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

  
  

}

void loop() {

 record();  // //append a data string to SDcard 




 delay(5000);
}






void record(){

  // check if SD card is present
  if (!SD.begin(SDCard_CS)) {
    // Blink status for the failure in recording
    digitalWrite(Status_RED, HIGH);
    delay (100);
    digitalWrite(Status_RED, LOW);
    delay (100);
    digitalWrite(Status_RED, HIGH);
    delay (100);
    digitalWrite(Status_RED, LOW);
    return;
  }


// assembly the dataString
  String dataString = "";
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
