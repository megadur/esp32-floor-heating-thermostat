# 🏡 Weekend House Smart Thermostat Project

A complete smart thermostat system using Guition ESP32-S3-4848S040 display, ZB-BOX3 Zigbee coordinator, and Home Assistant integration.

## 📋 Project Overview

### Hardware Components
- **Main Display**: Guition ESP32-S3-4848S040 (XH-S3E) with 4.0" TFT touchscreen
- **Zigbee Coordinator**: ZB-BOX3 for temperature sensors and smart devices
- **Lighting Control**: FUT035S dual white ceiling controller
- **Temperature Visualization**: RGB LED accent lighting
- **Smart Home Hub**: Orange Pi V2 with Home Assistant Container

### System Architecture
```
Temperature Sensors (Zigbee) → ZB-BOX3 → Home Assistant → Guition Display
                                   ↓
                            Smart Switches/Lighting
                                   ↓
                              RGB Visualization
```

## 🎯 Current Status

### ✅ Completed
- [x] Guition XH-S3E hardware working with 86Switch firmware
- [x] WiFi connectivity established (192.168.1.58)
- [x] Touch interface operational with time/date display
- [x] Development environment setup (Python 3.12, ESPHome, PlatformIO)
- [x] Home Assistant integration configurations created
- [x] Weekend house deployment plan documented

### 🔄 Next Steps
- [ ] Configure ZB-BOX3 coordinator at weekend house
- [ ] Install FUT035S ceiling lighting controller
- [ ] Set up temperature sensors per room
- [ ] Configure RGB accent lighting for temperature visualization
- [ ] Complete Home Assistant automation setup

## 📁 Project Structure

```
floor_heating_thermostat/
├── docs/                    # Documentation
├── configs/                 # Working configurations
├── archive/                 # Old test files
├── hardware/               # Hardware specifications
└── home_assistant/         # HA integration files
```

## 🚀 Quick Start

1. **Take Guition device** (already working) to weekend house
2. **Configure WiFi** for weekend house network
3. **Install ZB-BOX3** and add to Home Assistant
4. **Follow setup guide** in `docs/WEEKEND_HOUSE_SETUP.md`

## 📖 Documentation

- **[Weekend House Setup](docs/WEEKEND_HOUSE_SETUP.md)** - Complete deployment guide
- **[Hardware Info](hardware/XH_S3E_HARDWARE_INFO.md)** - Technical specifications
- **[Home Assistant Integration](home_assistant/README.md)** - HA configuration guide
- **[Project Status](docs/PROJECT_STATUS.md)** - Current progress and next steps

## 🛠️ Technical Notes

- **ESP-IDF Compilation**: Known Windows toolchain issues - using existing firmware
- **Working Solution**: 86Switch firmware + Home Assistant integration
- **Custom Development**: Available when ESP-IDF issues resolved

## 🏡 Features

### Smart Thermostat
- Multi-room temperature monitoring
- Touch interface control
- Remote access via Home Assistant
- Automatic heating control

### Adaptive Lighting
- Temperature-responsive ceiling lighting (FUT035S)
- RGB accent lighting for visual temperature feedback
- Circadian rhythm adaptation
- Heating status indication

### Home Automation
- Presence-based automation
- Energy monitoring
- Voice control integration ready
- Weather compensation

---

**Project Status**: Ready for weekend house deployment! 🎯