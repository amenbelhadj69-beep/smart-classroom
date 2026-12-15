#include <WiFi.h>
#include <Firebase_ESP_Client.h>
#include <DHT.h>

/* WiFi and Firebase credentials, see secrets.example.h */
#include "secrets.h"

/* ===== PINS ===== */
#define PIR1_PIN 18
#define PIR2_PIN 19
#define DHT_PIN  21
#define DHTTYPE  DHT22

#define TIME_WINDOW 1500
#define PRINT_INTERVAL 7000

/* ===== OBJECTS ===== */
DHT dht(DHT_PIN, DHTTYPE);
FirebaseData fbdo;
FirebaseAuth auth;
FirebaseConfig config;

/* ===== VARIABLES ===== */
unsigned long t1 = 0, t2 = 0;
unsigned long lastPrint = 0;
bool lastPir1 = 0, lastPir2 = 0;
int peopleCount = 0;

/* ===== SETUP ===== */
void setup() {
  Serial.begin(115200);

  pinMode(PIR1_PIN, INPUT_PULLDOWN);
  pinMode(PIR2_PIN, INPUT_PULLDOWN);

  dht.begin();

  /* ===== WIFI ===== */
  WiFi.begin(WIFI_SSID, WIFI_PASSWORD);
  Serial.print("Connecting to WiFi");

  while (WiFi.status() != WL_CONNECTED) {
    Serial.print(".");
    delay(500);
  }

  Serial.println("\nWiFi connected!");
  Serial.print("IP: ");
  Serial.println(WiFi.localIP());

  /* ===== FIREBASE ===== */
  config.api_key = API_KEY;
  config.database_url = DATABASE_URL;

  Firebase.begin(&config, &auth);
  Firebase.reconnectWiFi(true);

  Serial.println("Firebase connected");

  Serial.println("Warming up PIRs...");
  delay(60000);
  Serial.println("System READY");
}

/* ===== LOOP ===== */
void loop() {
  bool pir1 = digitalRead(PIR1_PIN);
  bool pir2 = digitalRead(PIR2_PIN);
  unsigned long now = millis();

  // Rising edges
  if (pir1 && !lastPir1) t1 = now;
  if (pir2 && !lastPir2) t2 = now;

  // Entry / Exit
  if (t1 && t2) {
    long diff = t1 - t2;

    if (abs(diff) <= TIME_WINDOW) {
      if (diff < 0) peopleCount++;
      else if (peopleCount > 0) peopleCount--;
    }

    t1 = 0;
    t2 = 0;
  }

  lastPir1 = pir1;
  lastPir2 = pir2;

  // Send data every 7 seconds
  if (millis() - lastPrint >= PRINT_INTERVAL) {
    lastPrint = millis();

    float temp = dht.readTemperature();
    float hum  = dht.readHumidity();

    if (!isnan(temp) && !isnan(hum)) {
      Firebase.RTDB.setInt(&fbdo, "/classroom/people", peopleCount);
      Firebase.RTDB.setFloat(&fbdo, "/classroom/temperature", temp);
      Firebase.RTDB.setFloat(&fbdo, "/classroom/humidity", hum);

      Serial.println("📤 Data sent to Firebase");
    } else {
      Serial.println("❌ DHT read failed");
    }
  }

  delay(50);
}
