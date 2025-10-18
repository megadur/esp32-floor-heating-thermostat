# Orange Pi Home Assistant Configuration
# Complete setup guide for multi-room smart home with Guition control panel

## 🏠 System Architecture

```
Orange Pi (Home Assistant)
├── Zigbee Coordinator (USB dongle)
├── Zigbee Temperature Sensors (each room)
├── Smart Switches (heating valves)
├── Smart Lights (each room)
├── Media Players
└── WiFi → Guition Display Panel
```

## 📡 Required Hardware

### Orange Pi Setup:
- **Orange Pi 5** (recommended) or Orange Pi 4 LTS
- **MicroSD card** 32GB+ (Class 10)
- **Zigbee USB Coordinator**: Sonoff Zigbee 3.0 USB Dongle Plus or ConBee II
- **Ethernet connection** (more stable than WiFi)

### Per Room (4 rooms):
- **Temperature Sensor**: Aqara Temperature/Humidity Sensor (~$10 each)
- **Smart Valve Switch**: Sonoff Basic R2 or Shelly 1 (~$8 each)
- **Smart Lights**: Philips Hue, IKEA Tradfri, or Zigbee bulbs

### Control Panel:
- **Guition ESP32-S3-4848S040** (your existing board)

## 🔧 Home Assistant Configuration

### 1. configuration.yaml
```yaml
# Orange Pi Home Assistant configuration.yaml

default_config:

# Zigbee Integration (ZHA)
zha:
  usb_path: /dev/ttyUSB0  # Your Zigbee coordinator path
  database_path: /config/zigbee.db

# Multi-room Climate Control
climate:
  # Living Room
  - platform: generic_thermostat
    name: Living Room Thermostat
    heater: switch.living_room_heating_valve
    target_sensor: sensor.living_room_temperature_sensor_temperature
    min_temp: 16
    max_temp: 26
    target_temp: 21
    
  # Bedroom  
  - platform: generic_thermostat
    name: Bedroom Thermostat
    heater: switch.bedroom_heating_valve
    target_sensor: sensor.bedroom_temperature_sensor_temperature
    min_temp: 16
    max_temp: 26
    target_temp: 20
    
  # Kitchen
  - platform: generic_thermostat
    name: Kitchen Thermostat
    heater: switch.kitchen_heating_valve
    target_sensor: sensor.kitchen_temperature_sensor_temperature
    min_temp: 16
    max_temp: 26
    target_temp: 21
    
  # Bathroom
  - platform: generic_thermostat
    name: Bathroom Thermostat
    heater: switch.bathroom_heating_valve
    target_sensor: sensor.bathroom_temperature_sensor_temperature
    min_temp: 18
    max_temp: 26
    target_temp: 22

# Group all heating valves
switch:
  - platform: group
    name: All Heating Valves
    entities:
      - switch.living_room_heating_valve
      - switch.bedroom_heating_valve
      - switch.kitchen_heating_valve
      - switch.bathroom_heating_valve

# Group all lights
light:
  - platform: group
    name: All House Lights
    entities:
      - light.living_room_main
      - light.bedroom_main
      - light.kitchen_main
      - light.bathroom_main

# House occupancy detection
binary_sensor:
  - platform: template
    sensors:
      house_occupied:
        friendly_name: "House Occupied"
        value_template: >-
          {{
            is_state('binary_sensor.living_room_motion', 'on') or
            is_state('binary_sensor.bedroom_motion', 'on') or
            is_state('binary_sensor.kitchen_motion', 'on') or
            is_state('binary_sensor.bathroom_motion', 'on')
          }}
        delay_off:
          minutes: 30

# Automation
automation:
  # Heating schedule
  - alias: "Morning Heating"
    trigger:
      platform: time
      at: "06:30:00"
    action:
      - service: climate.set_temperature
        target:
          entity_id: 
            - climate.living_room_thermostat
            - climate.kitchen_thermostat
        data:
          temperature: 22
          
  - alias: "Night Energy Saving"
    trigger:
      platform: time
      at: "23:00:00"
    action:
      - service: climate.set_temperature
        target:
          entity_id: climate.living_room_thermostat
        data:
          temperature: 19

# Energy monitoring
sensor:
  - platform: template
    sensors:
      total_heating_power:
        friendly_name: "Total Heating Power"
        unit_of_measurement: "W"
        value_template: >-
          {{ 
            (states('switch.living_room_heating_valve') == 'on') | int * 500 +
            (states('switch.bedroom_heating_valve') == 'on') | int * 300 +
            (states('switch.kitchen_heating_valve') == 'on') | int * 400 +
            (states('switch.bathroom_heating_valve') == 'on') | int * 200
          }}
```

### 2. Device Entity Names (for Guition config)

Update these in your `smart_home_panel.yaml`:

```yaml
substitutions:
  # Temperature Sensors (Zigbee)
  living_room_temp_sensor: "sensor.living_room_temperature_sensor_temperature"
  bedroom_temp_sensor: "sensor.bedroom_temperature_sensor_temperature"
  kitchen_temp_sensor: "sensor.kitchen_temperature_sensor_temperature"
  bathroom_temp_sensor: "sensor.bathroom_temperature_sensor_temperature"
  
  # Heating Valve Switches
  living_room_valve: "switch.living_room_heating_valve"
  bedroom_valve: "switch.bedroom_heating_valve"
  kitchen_valve: "switch.kitchen_heating_valve"
  bathroom_valve: "switch.bathroom_heating_valve"
  
  # Lighting
  living_room_lights: "light.living_room_main"
  bedroom_lights: "light.bedroom_main"
  kitchen_lights: "light.kitchen_main"
  bathroom_lights: "light.bathroom_main"
```

## 🛠 Installation Steps

### 1. Orange Pi Setup
```bash
# Flash Home Assistant OS to SD card
# Use Raspberry Pi Imager or Balena Etcher
# Image: Home Assistant OS for Generic x86-64

# Insert Zigbee coordinator USB dongle
# Boot Orange Pi and access Home Assistant web interface
```

### 2. Zigbee Device Pairing
```
1. Go to Settings → Devices & Services → ZHA
2. Add Integration → ZHA
3. Configure USB path: /dev/ttyUSB0
4. Pair each Zigbee device:
   - Temperature sensors (hold button 5 seconds)
   - Smart switches (follow pairing instructions)
   - Smart lights (power cycle 5 times)
```

### 3. Smart Switch Installation (Heating Valves)
```
⚠️ ELECTRICAL SAFETY WARNING ⚠️
- Turn OFF main power before installation
- Use qualified electrician if unsure
- Follow local electrical codes

Wiring Example (Sonoff Basic):
├── L (Live) → Valve power supply
├── N (Neutral) → Valve neutral
└── Output → Heating valve control wire
```

### 4. ESPHome Device Integration
```bash
# On Orange Pi, install ESPHome add-on
# Add the Guition device via ESPHome dashboard
# Device will auto-discover in Home Assistant
```

## 📊 Dashboard Configuration

### Lovelace Card Example:
```yaml
# dashboard.yaml
title: Smart Home Control
views:
  - title: Heating
    cards:
      - type: entities
        title: Room Temperatures
        entities:
          - climate.living_room_thermostat
          - climate.bedroom_thermostat
          - climate.kitchen_thermostat
          - climate.bathroom_thermostat
          
      - type: thermostat
        entity: climate.living_room_thermostat
        
      - type: entities
        title: Heating Valves
        entities:
          - switch.living_room_heating_valve
          - switch.bedroom_heating_valve
          - switch.kitchen_heating_valve
          - switch.bathroom_heating_valve
```

## 🔧 Hardware Wiring Guide

### Heating Valve Control:
```
Central Heating Manifold:
├── Living Room Valve → Sonoff Basic → WiFi → HA
├── Bedroom Valve → Sonoff Basic → WiFi → HA
├── Kitchen Valve → Sonoff Basic → WiFi → HA
└── Bathroom Valve → Sonoff Basic → WiFi → HA

Each valve:
230V AC → Smart Switch → Valve Actuator (24V/230V)
```

### Zigbee Network Layout:
```
Orange Pi + Zigbee Coordinator (central)
├── Living Room: Temp sensor, Motion sensor, Smart bulbs
├── Bedroom: Temp sensor, Motion sensor, Smart bulbs  
├── Kitchen: Temp sensor, Motion sensor, Smart bulbs
└── Bathroom: Temp sensor, Motion sensor, Smart bulbs
```

## 📱 Guition Display Features

The smart panel will provide:
- ✅ **Multi-room temperature control**
- ✅ **Individual valve control**
- ✅ **Lighting control per room**
- ✅ **Media player controls**
- ✅ **Energy monitoring**
- ✅ **Automated schedules**
- ✅ **Home/Away modes**

## 💡 Pro Tips

1. **Zigbee Network**: Add powered devices (smart plugs) as routers to extend range
2. **Backup**: Regular HA snapshots to external storage
3. **Monitoring**: Set up HA mobile app for remote access
4. **Security**: Enable SSL and strong passwords
5. **Updates**: Keep Orange Pi and HA updated regularly

This setup gives you a professional multi-zone heating system with beautiful touch control!