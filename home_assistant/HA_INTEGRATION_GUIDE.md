# Floor Heating Thermostat - Home Assistant Integration
## Guition ESP32-S3-4848S040 Setup Guide

### 🎯 **Perfect Solution for Limited GPIO Access**

Since your Guition ESP32-S3-4848S040 only has:
- Serial connector
- Battery connectors  
- Speaker connector
- **Built-in relay on GPIO40**

We'll use **Home Assistant integration** for temperature sensing - this is actually a **better approach**!

### ✅ **Advantages of HA Integration:**

1. **No GPIO wiring required** - works with existing connectors
2. **Temperature sensor anywhere** - not limited to display location
3. **Multiple sensor support** - average from multiple rooms
4. **Existing HA sensors** - Zigbee, Z-Wave, WiFi sensors
5. **Remote monitoring** - full HA dashboard integration
6. **Safety features** - sensor timeout protection

### 🔌 **Required Hardware:**

**For the Display:**
- Guition ESP32-S3-4848S040 (your existing board) ✅
- Built-in relay on GPIO40 for heating control ✅

**For Temperature Sensing (choose one):**
- Zigbee temperature sensor (recommended)
- WiFi temperature sensor (ESP32/ESP8266 based)
- Z-Wave temperature sensor
- Existing smart thermostat sensor

**For Heating Control:**
- Relay wiring to heating system (pump, valve, or boiler control)

### 📱 **Home Assistant Setup:**

1. **Add Temperature Sensor to HA:**
```yaml
# Example: Zigbee temperature sensor
# Will appear as: sensor.living_room_temperature
```

2. **Create Climate Entity (optional):**
```yaml
# configuration.yaml
climate:
  - platform: generic_thermostat
    name: Floor Heating
    heater: switch.floor_heating_thermostat_heating_relay
    target_sensor: sensor.living_room_temperature
```

### 🛠 **ESPHome Configuration:**

**Update these entities in the YAML:**
```yaml
substitutions:
  # Replace with your actual HA sensor entities
  temperature_sensor_entity: "sensor.living_room_temperature"
  thermostat_entity: "climate.floor_heating"
```

**Common Temperature Sensor Entities:**
- `sensor.living_room_temperature` (Zigbee/Z-Wave)
- `sensor.esp32_temperature` (DIY ESP32 sensor)
- `sensor.xiaomi_temp_humid_sensor_temperature`
- `sensor.sonoff_th_temperature`

### 🔧 **Wiring - Only Heating Control:**

```
Guition ESP32-S3-4848S040 Built-in Relay:
├── COM (Common) → Heating system common
├── NO (Normally Open) → Heating pump/valve control
└── NC (Normally Closed) → Not used

Power:
├── USB-C → 5V power supply
└── Optional: Battery backup via battery connectors
```

### 📊 **Features Included:**

✅ **Temperature Control:**
- Home Assistant sensor integration
- Multiple preset modes (Home/Away/Night/Boost)
- Manual override capability
- Safety sensor timeout protection

✅ **Scheduling:**
- Morning warmup (6:00 AM)
- Night energy saving (10:00 PM)  
- Customizable daily schedules

✅ **Safety Features:**
- Sensor connection monitoring
- Minimum cycle times (prevents relay damage)
- Temperature deadband control
- Automatic safe mode if sensor fails

✅ **Integration:**
- Home Assistant dashboard
- Web interface on the device
- OTA updates
- WiFi connectivity with fallback AP

### 🚀 **Quick Start:**

1. **Set up temperature sensor in Home Assistant**
2. **Update entity names** in the YAML configuration
3. **Flash the ESPHome configuration** to your Guition board
4. **Wire the relay** to your heating system
5. **Test and customize** temperature settings

### 📱 **Recommended Temperature Sensors:**

**Budget Option:**
- Sonoff SNZB-02 (Zigbee, $8-12)
- Xiaomi Aqara (Zigbee, $10-15)

**DIY Option:**
- ESP32 + DHT22 (WiFi, $5-8)
- ESP8266 + DS18B20 (WiFi, $4-6)

**Premium Option:**
- Aqara Temperature/Humidity/Pressure (Zigbee, $15-20)
- Philips Hue Motion + Temperature (Zigbee, $25-30)

### 🎛 **Display Integration:**

The Guition display will show:
- Current room temperature (from HA sensor)
- Target temperature
- Heating status (ON/OFF)
- Current preset mode
- Schedule information
- Connection status

This approach gives you a **professional smart thermostat** without needing any GPIO access on the display module!