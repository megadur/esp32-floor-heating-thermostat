# Floor Heating Thermostat Setup Guide
## Guition ESP32-S3-4848S040 Smart Thermostat

### Hardware Requirements

1. **Main Board**: Guition ESP32-S3-4848S040 (4.0" TFT Display)
2. **Temperature Sensor**: DS18B20 Digital Temperature Sensor
   - Waterproof version recommended for floor sensing
   - 3-wire connection (VCC, GND, DATA)
3. **Relay Module**: 5V/10A Relay Module
   - For controlling heating system (pump, valve, or boiler)
   - Optocoupler isolation recommended
4. **Power Supply**: 5V/2A minimum
5. **Resistor**: 4.7kΩ pull-up resistor for DS18B20

### Wiring Connections

```
DS18B20 Temperature Sensor:
├── Red Wire (VCC)    → ESP32 3.3V
├── Black Wire (GND)  → ESP32 GND
└── Yellow Wire (DATA)→ GPIO41 (with 4.7kΩ pull-up to 3.3V)

Relay Module:
├── VCC  → ESP32 5V
├── GND  → ESP32 GND
├── IN   → GPIO40
└── COM/NO → Floor Heating Control (Pump/Valve)

Guition ESP32-S3-4848S040:
├── USB-C → Power + Programming
├── GPIO40 → Relay Control
├── GPIO41 → Temperature Sensor
└── Display → Built-in 4.0" TFT
```

### Safety Considerations

⚠️ **IMPORTANT SAFETY NOTES**:
- Floor heating systems operate at high voltage/current
- Use proper electrical isolation between ESP32 and heating system
- Install appropriate circuit breakers and safety switches
- Consider professional installation for mains voltage connections
- Test thoroughly before connecting to actual heating system

### Configuration Steps

1. **Find DS18B20 Address**:
   ```yaml
   # Add this temporarily to find sensor address
   dallas:
     - pin: GPIO41
       update_interval: 10s
   
   sensor:
     - platform: dallas
       name: "Temperature Sensor Debug"
       # Remove address line to see all detected sensors
   ```

2. **Update WiFi Credentials**:
   ```yaml
   wifi:
     networks:
       - ssid: "YourActualWiFiName"
         password: "YourActualWiFiPassword"
   ```

3. **Generate Encryption Keys**:
   ```bash
   # Run in terminal to generate random keys
   openssl rand -hex 32  # For API encryption key
   openssl rand -base64 32  # For OTA password
   ```

### Temperature Settings Customization

Adjust these values in the substitutions section based on your floor heating system:

```yaml
substitutions:
  min_temperature: "15"        # Adjust for your comfort
  max_temperature: "28"        # Floor heating max safe temp
  temperature_step: "0.5"      # Precision level
  
  # Preset temperatures
  home_temperature: "22"       # Your comfortable temperature
  away_temperature: "18"       # Energy saving temperature
  night_temperature: "20"      # Sleeping temperature
  boost_temperature: "25"      # Quick warm-up temperature
  
  # Timing protection
  min_heating_off_time: "300s" # Prevents rapid cycling
  min_heating_run_time: "60s"  # Minimum run time
  heat_deadband: "0.3"         # Temperature tolerance
```

### Schedule Customization

Modify the automation section for your daily routine:

```yaml
automation:
  # Wake up warm (6:00 AM)
  - id: morning_schedule
    trigger:
      platform: time
      hours: 6  # Change to your wake-up time
      minutes: 0
    action:
      - climate.control:
          id: floor_thermostat
          preset: Home

  # Energy saving during work hours (9:00 AM)
  - id: away_schedule
    trigger:
      platform: time
      hours: 9  # When you leave for work
      minutes: 0
    action:
      - climate.control:
          id: floor_thermostat
          preset: Away
```

### Installation Process

1. **Flash the Firmware**:
   ```bash
   cd C:/data/code/ESP32/floor_heating_thermostat
   
   # Install ESPHome if not already installed
   pip install esphome
   
   # Compile and flash
   esphome compile floor_heating_main.yaml
   esphome upload floor_heating_main.yaml
   ```

2. **Initial Setup**:
   - Connect ESP32 to computer via USB
   - Flash the configuration
   - Connect to WiFi network
   - Find device IP address in router or ESPHome logs

3. **Hardware Assembly**:
   - Connect temperature sensor to GPIO41
   - Connect relay module to GPIO40
   - Test with low voltage before connecting heating system

4. **Testing**:
   - Monitor temperature readings in Home Assistant or web interface
   - Test relay switching with manual override
   - Verify heating cycles work correctly
   - Check safety timings and deadband operation

### Home Assistant Integration

Once flashed, the device will automatically appear in Home Assistant:

1. **Climate Entity**: `climate.floor_heating_thermostat`
2. **Temperature Sensor**: `sensor.room_temperature`
3. **Heating Status**: `binary_sensor.heating_active`
4. **Manual Controls**: Various switches and number inputs

### Monitoring and Logs

Access the device web interface at `http://[device-ip]` to monitor:
- Current temperature
- Target temperature
- Heating status
- System logs
- WiFi strength

### Troubleshooting

**Temperature sensor not detected**:
- Check wiring connections
- Verify 4.7kΩ pull-up resistor
- Use ESPHome logs to see detected addresses

**Relay not switching**:
- Check GPIO40 connection
- Verify relay module power supply
- Test with manual override switch

**WiFi connection issues**:
- Check credentials in configuration
- Use fallback AP mode: "Floor Heating Thermostat Fallback"
- Password: "ConfigAP123"

**Heating cycling too frequently**:
- Increase `min_heating_off_time`
- Adjust `heat_deadband` value
- Check temperature sensor placement

### Advanced Features

The configuration includes:
- ✅ Temperature scheduling (morning, day, evening, night)
- ✅ Preset modes (Home, Away, Night, Boost)
- ✅ Safety timings and deadband control
- ✅ Manual override capability
- ✅ Web interface and Home Assistant integration
- ✅ OTA updates for easy maintenance
- ✅ Comprehensive logging and monitoring

### Next Steps

1. Flash the basic configuration
2. Test temperature sensor readings
3. Verify relay operation
4. Customize temperatures and schedules
5. Integrate with your floor heating system
6. Set up Home Assistant automations
7. Consider adding additional sensors (outdoor temp, humidity)

This smart thermostat will provide precise floor heating control with energy-saving features and remote monitoring capabilities!