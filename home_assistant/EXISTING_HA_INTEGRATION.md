# Integration Guide - Existing Orange Pi V2 Home Assistant
# Connect Guition ESP32-S3 panel to your running HA at 192.168.1.64:8123

## 🎯 **Current Situation - Perfect Setup!**

✅ **You Already Have:**
- Orange Pi V2 running Home Assistant (Docker)
- HA accessible at http://192.168.1.64:8123/
- Network infrastructure in place

✅ **What We Need to Add:**
- ESPHome integration in your existing HA
- Zigbee coordinator (if not already installed)
- Smart switches for heating valves
- Temperature sensors per room
- Guition panel integration

## 📋 **Step-by-Step Integration**

### Step 1: Check Your Current HA Setup

Access your Home Assistant at http://192.168.1.64:8123/ and check:

1. **HA Version**: Go to Settings → About
   - Recommended: 2024.10+ for full ESPHome support
   
2. **Add-ons Available**: Settings → Add-ons
   - If you see "Add-on Store", you have Home Assistant OS/Supervised ✅
   - If not, you have Core/Container (we'll use different method)

3. **Current Integrations**: Settings → Devices & Services
   - Check if you already have Zigbee (ZHA/Zigbee2MQTT)
   - Check for existing ESPHome integration

### Step 2: Install ESPHome Integration

#### Option A: If you have Add-on Store (HA OS/Supervised):
```
1. Settings → Add-ons → Add-on Store
2. Search "ESPHome"
3. Install ESPHome add-on
4. Start the add-on
5. Open Web UI (will be at http://192.168.1.64:6052/)
```

#### Option B: If you have HA Container/Core:
```bash
# On your Orange Pi, add ESPHome as separate container
docker run -d \
  --name esphome \
  --restart unless-stopped \
  -p 6052:6052 \
  -v /path/to/esphome:/config \
  -e TZ=Europe/London \
  ghcr.io/esphome/esphome
```

### Step 3: Add ESPHome Integration to HA
```
1. In HA: Settings → Devices & Services
2. Add Integration → ESPHome
3. Host: 192.168.1.64 (or leave blank for auto-discovery)
4. Port: 6052
```

### Step 4: Flash Test Configuration

1. **Update WiFi settings** in `test_existing_ha.yaml`:
```yaml
wifi:
  networks:
    - ssid: "YourActualWiFiName"     # Same network as Orange Pi
      password: "YourActualPassword"  # Your WiFi password
```

2. **Flash the test config**:
```bash
cd /c/data/code/ESP32/floor_heating_thermostat

# Install ESPHome locally (if needed)
pip install esphome

# Compile and flash test configuration
esphome compile test_existing_ha.yaml
esphome upload test_existing_ha.yaml
```

3. **Check HA Integration**:
   - Device should auto-discover in HA
   - Go to Settings → Devices & Services → ESPHome
   - You should see "Guition Test Panel"

### Step 5: Verify Connection

In Home Assistant:
1. **Check Device**: Settings → Devices & Services → ESPHome → Guition Test Panel
2. **Test Control**: Developer Tools → Services
   ```yaml
   service: switch.turn_on
   target:
     entity_id: switch.ha_connection_test
   ```
3. **Monitor Logs**: Settings → System → Logs

### Step 6: Add Zigbee Support (if needed)

#### Check Current Setup:
- Settings → Devices & Services
- Look for "Zigbee Home Automation (ZHA)" or "Zigbee2MQTT"

#### If No Zigbee Coordinator:
```
Hardware needed: Sonoff Zigbee 3.0 USB Dongle Plus (~$15)

1. Connect USB dongle to Orange Pi
2. In HA: Settings → Devices & Services → Add Integration
3. Search "ZHA" → Add Integration
4. Select USB path (usually /dev/ttyUSB0)
5. Follow setup wizard
```

### Step 7: Add Smart Heating Components

#### A) Smart Switches for Valve Control:
Recommended: Sonoff Basic R2 or Shelly 1 (~$8 each)

1. **Flash with ESPHome** (before installation):
```bash
# For Sonoff Basic R2
esphome wizard sonoff_valve_switch.yaml
# Configure as simple relay switch
```

2. **Install in Electrical Panel** (⚠️ Hire electrician if needed):
```
230V Supply → Smart Switch → Heating Valve Actuator
```

#### B) Temperature Sensors:
Recommended: Aqara Temperature/Humidity Sensor (~$12 each)

1. **Pair with ZHA**:
   - Settings → Devices & Services → ZHA
   - Add Device → Hold sensor button 5 seconds
   - Device appears as temperature/humidity sensor

## 🔧 **Updated System Architecture**

```
Orange Pi V2 (192.168.1.64)
├── Home Assistant (Docker) :8123
├── ESPHome Add-on :6052
├── ZHA Integration (USB Zigbee coordinator)
│
├── Zigbee Network:
│   ├── Living Room Temp Sensor
│   ├── Bedroom Temp Sensor
│   ├── Kitchen Temp Sensor
│   └── Bathroom Temp Sensor
│
├── WiFi Smart Switches:
│   ├── Living Room Valve Control
│   ├── Bedroom Valve Control
│   ├── Kitchen Valve Control
│   └── Bathroom Valve Control
│
└── WiFi Display Panel:
    └── Guition ESP32-S3 (full control interface)
```

## 📊 **Reduced Shopping List**

Since you have Orange Pi + HA already:

| Item | Qty | Price | Total | Status |
|------|-----|-------|-------|--------|
| Orange Pi V2 + HA | 1 | $0 | $0 | ✅ **You have this!** |
| Zigbee USB Coordinator | 1 | $15 | $15 | Needed (unless you have one) |
| Temperature Sensors | 4 | $12 | $48 | Per room |
| Smart Valve Switches | 4 | $8 | $32 | Heating control |
| Guition Panel | 1 | $0 | $0 | ✅ **You have this!** |
| **TOTAL** | | | **$95** | 87% savings! |

## ⚡ **Quick Test Checklist**

- [ ] Home Assistant accessible at 192.168.1.64:8123
- [ ] ESPHome integration added to HA
- [ ] WiFi credentials updated in test config
- [ ] Guition panel flashed with test config  
- [ ] Device auto-discovered in HA
- [ ] Test switch controllable from HA dashboard
- [ ] Ready for full smart home config!

## 🎯 **Next Steps After Test**

1. **Test works?** → Flash full `smart_home_panel.yaml`
2. **Add Zigbee coordinator** → Pair temperature sensors
3. **Install smart switches** → Control heating valves
4. **Configure rooms** → Update entity names in YAML
5. **Enjoy your smart home!** 🏠✨

Your existing setup is perfect - this saves you $140 and weeks of setup time!