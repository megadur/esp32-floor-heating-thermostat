# Quick Start Instructions - Connect to Your Existing Home Assistant

## 🚀 **Immediate Next Steps**

Your Orange Pi V2 with Home Assistant at `192.168.1.64:8123` is perfect! Here's how to add your Guition panel:

### Step 1: Check Your Current HA Setup

1. **Visit** http://192.168.1.64:8123/
2. **Log in** to your Home Assistant
3. **Check what you already have:**

```
Settings → About
├── Check HA Version (need 2024.6+)
├── Installation Type (Core/Container/OS?)
└── Version info

Settings → Devices & Services  
├── Look for existing integrations
├── ESPHome (if already installed)
├── ZHA or Zigbee2MQTT (Zigbee coordinator)
└── Any existing smart devices
```

### Step 2: Add ESPHome Integration

#### If you have Supervisor/OS (Add-on Store available):
```
Settings → Add-ons → Add-on Store → Search "ESPHome" → Install
```

#### If you have Core/Container (No add-on store):
```bash
# SSH to your Orange Pi
ssh pi@192.168.1.64

# Add ESPHome as Docker container
docker run -d \
  --name esphome \
  --restart unless-stopped \
  -p 6052:6052 \
  -v esphome_config:/config \
  ghcr.io/esphome/esphome

# Then in HA: Settings → Integrations → Add → ESPHome
```

### Step 3: Update Test Config with Your WiFi

Edit `test_existing_ha.yaml` and update:

```yaml
wifi:
  networks:
    - ssid: "YourActualWiFiName"      # ← Change this
      password: "YourActualPassword"   # ← Change this
```

### Step 4: Flash and Test

```bash
# In your project directory
cd /c/data/code/ESP32/floor_heating_thermostat

# Flash test configuration to Guition panel
esphome compile test_existing_ha.yaml
esphome upload test_existing_ha.yaml --device COM7  # Use your COM port
```

### Step 5: Verify in Home Assistant

1. **Go to** Settings → Devices & Services
2. **Look for** "Guition Test Panel" (should auto-discover)
3. **Click** on it to see all entities
4. **Test control** from HA dashboard

---

## 📋 **What to Check in Your Current HA**

Please check and let me know:

### Current Integrations:
- [ ] Do you have **ESPHome** already?
- [ ] Do you have **Zigbee coordinator** (ZHA/Zigbee2MQTT)?
- [ ] Any existing **smart switches** or **temperature sensors**?
- [ ] What **smart devices** do you already have?

### HA Installation Type:
- [ ] **Home Assistant OS** (full features, add-on store)
- [ ] **Home Assistant Supervised** (add-ons available)
- [ ] **Home Assistant Core** (Python, manual setup)
- [ ] **Home Assistant Container** (Docker, no add-ons)

### Network Setup:
- [ ] WiFi network name your Guition should connect to
- [ ] Is Orange Pi on same network as where Guition will be?

---

## 💰 **Updated Budget (You Save Big!)**

| Component | Status | Savings |
|-----------|--------|---------|
| Orange Pi + HA Setup | ✅ **You have this!** | **$140** |
| Network Infrastructure | ✅ **Already done!** | **$50** |
| Basic HA Configuration | ✅ **Running!** | **$100** |
| **Total Savings** | | **$290** |

**Remaining needed:**
- Zigbee coordinator: $15 (if you don't have one)
- Temperature sensors: $48 (4 × $12)
- Smart valve switches: $32 (4 × $8)
- **New total: ~$95** instead of $385!

---

## 🔧 **Once Test Works, Full Integration:**

1. **Test successful?** → Flash full `smart_home_panel.yaml`
2. **Add Zigbee devices** → Temperature sensors per room
3. **Install smart switches** → Control heating valves  
4. **Configure rooms** → Update entity names
5. **Enjoy!** → Professional smart home system

Your existing setup is **perfect** - this integration will be smooth and fast! 🎯