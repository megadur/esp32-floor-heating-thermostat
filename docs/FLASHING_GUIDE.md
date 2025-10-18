# 🔥 Flash Your Guition XH-S3E - Step-by-Step Guide

## 📋 **Available Pre-built Firmware:**

| Firmware | Description | Best for |
|----------|-------------|----------|
| `4.0_LvglWidgets.bin` | Full LVGL GUI with widgets | ⭐ **Smart Thermostat** |
| `JC4848W540C_I_W-V2.1-NEWUI.bin` | New UI design | Modern interface |
| `switch86_lvgl_music.bin` | Music player interface | Media control |
| `86Switch_onoff_v1.3.bin` | Simple switch control | Basic automation |

## 🎯 **Recommended: Start with `4.0_LvglWidgets.bin`**
This firmware has the thermostat widgets you need!

## 🛠️ **Method 1: ESP Flash Download Tool (Recommended)**

### **Step 1: Prepare Hardware**
```
1. Connect XH-S3E via USB-C cable
2. Hold BOOT button while connecting (if needed)
3. Release BOOT button after connection
4. Device should appear as COM port
```

### **Step 2: Use Espressif Flash Tool**
```bash
# Navigate to the flash tool directory
cd "C:\data\code\ESP32\4.0inch_ESP32-4848S040\8-Burn operation\flash_download_tool_3.9.3"

# Run the flash download tool
flash_download_tool_3.9.3.exe
```

### **Step 3: Flash Configuration**
```
1. Select ESP32-S3 chip
2. Add firmware file: ../Burn files/4.0_LvglWidgets.bin
3. Set address: 0x0000
4. Select correct COM port
5. Set baud rate: 921600
6. Click START to flash
```

## 🌐 **Method 2: Web-based Flashing (Easiest)**

### **Step 1: Open ESP Web Tools**
Open in Chrome/Edge: https://web.esphome.io/

### **Step 2: Connect Device**
1. Click "Connect"
2. Select your COM port
3. Choose "Install Custom Firmware"

### **Step 3: Upload Firmware**
1. Select `4.0_LvglWidgets.bin`
2. Click "Install"
3. Wait for completion

## 📱 **Method 3: ESPTool Command Line**

```bash
# Install esptool if not already installed
pip install esptool

# Flash the firmware
esptool.py --chip esp32s3 \
  --port COM10 \
  --baud 921600 \
  write_flash 0x0000 \
  "C:\data\code\ESP32\4.0inch_ESP32-4848S040\8-Burn operation\Burn files\4.0_LvglWidgets.bin"
```

## 🏠 **After Flashing: Home Assistant Setup**

### **Step 1: Initial Device Setup**
```
1. Device boots with LVGL interface
2. Look for WiFi configuration screen
3. Connect to your weekend house WiFi
4. Note the device IP address
```

### **Step 2: Home Assistant Integration**
1. **Open Home Assistant** at `192.168.1.64:8123`
2. **Go to Settings → Integrations**
3. **Click "Add Integration"**
4. **Search for "ESPHome"**
5. **Enter device IP address**

### **Step 3: Configure Climate Control**
The `4.0_LvglWidgets.bin` should include thermostat widgets. If not, you can create automation in Home Assistant:

```yaml
# Add to Home Assistant configuration.yaml
climate:
  - platform: generic_thermostat
    name: "Floor Heating"
    heater: switch.guition_relay  # This will be the GPIO40 relay
    target_sensor: sensor.room_temperature
    min_temp: 15
    max_temp: 30
    target_temp: 21
    cold_tolerance: 0.3
    hot_tolerance: 0
    min_cycle_duration:
      minutes: 5
```

## 🔧 **Troubleshooting:**

### **Connection Issues:**
```bash
# Check device in Device Manager
# Should show as "USB-to-Serial" or similar

# Try different USB cable (USB-C data cable required)
# Hold BOOT button during connection if not detected
```

### **Flash Failures:**
```bash
# Reduce baud rate to 115200
# Try different USB port
# Ensure drivers are installed (CH340 or CP210x)
```

### **WiFi Connection Issues:**
1. **Check WiFi credentials** in device interface
2. **Verify 2.4GHz network** (ESP32 doesn't support 5GHz)
3. **Check router settings** for new device connections

## 📈 **Expected Results:**

### **After Successful Flash:**
- ✅ 4.0" TFT display shows LVGL widgets
- ✅ Touch interface responsive
- ✅ WiFi configuration accessible
- ✅ GPIO40 relay controllable

### **In Home Assistant:**
- ✅ Device auto-discovered or manually added
- ✅ Switch entities for relay control
- ✅ Sensor entities for device status
- ✅ Climate entity for thermostat control

## 🎯 **Next Steps:**

1. **Flash firmware** using Method 1 or 2
2. **Connect to WiFi** at weekend house
3. **Add to Home Assistant**
4. **Test relay control**
5. **Plan Zigbee sensor addition**

## 💡 **Pro Tips:**

- **Keep original firmware backup** before flashing
- **Test at home first** with your main WiFi
- **Document device IP** for Home Assistant setup
- **Take photos** of working interface for reference

**Ready to flash? The `4.0_LvglWidgets.bin` is your best starting point for the smart thermostat project!** 🚀