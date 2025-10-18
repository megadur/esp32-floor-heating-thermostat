# Weekend House Smart Home Setup Guide
# Orange Pi HA Container + Local ESPHome + Guition Panel

## 🏠 **Your Setup Overview**

✅ **What You Have:**
- Weekend house with single WiFi network
- Orange Pi V2 with Home Assistant Container (192.168.1.64:8123)
- ESPHome installed on your local computer
- Guition ESP32-S3-4848S040 panel
- Zigbee bridge (currently not at weekend house)

✅ **Perfect Setup Strategy:**
- Use local ESPHome for development and flashing
- Direct HA API integration (no ESPHome add-on needed)
- Plan for Zigbee coordinator when you bring it to weekend house

## 🔧 **Local ESPHome Workflow**

Since HA Container doesn't have add-ons, we'll use your local ESPHome installation:

### Step 1: Prepare Local ESPHome Environment
```bash
# Verify ESPHome is working on your computer
esphome version

# Create project directory (you already have this)
cd /c/data/code/ESP32/floor_heating_thermostat
```

### Step 2: Update WiFi Configuration

Edit `test_existing_ha.yaml` and update the WiFi settings:

```yaml
wifi:
  networks:
    - ssid: "YourActualWeekendHouseWiFi"  # ← Your weekend house WiFi name
      password: "YourActualWiFiPassword"   # ← Your weekend house WiFi password
```

### Step 3: Generate Home Assistant API Key

1. **At weekend house**, access HA: http://192.168.1.64:8123/
2. **Go to**: Profile → Long-Lived Access Tokens
3. **Create token**: Name it "Guition Panel"
4. **Copy the token** (long string starting with "eyJ...")

### Step 4: Update Configuration with API Key

```yaml
# In test_existing_ha.yaml, update the api section:
api:
  encryption:
    key: "your-generated-32-char-encryption-key"  # Generate with: openssl rand -hex 32
```

Or for direct token authentication:
```yaml
# Alternative: Use Home Assistant API token
api:
  password: "your-long-lived-access-token-here"
```

### Step 5: Flash from Local Computer

```bash
# Compile locally
esphome compile test_existing_ha.yaml

# Flash via USB (at your current location)
esphome upload test_existing_ha.yaml --device COM7  # Use your actual COM port

# Monitor logs during testing
esphome logs test_existing_ha.yaml --device COM7
```

## 📡 **Home Assistant Container Integration**

Since you're using HA Container, integration works differently:

### Auto-Discovery Method:
1. **Device will auto-discover** when on same network
2. **In HA**: Settings → Devices & Services
3. **Look for**: "Discovered" section with ESPHome device
4. **Click "Configure"** and follow setup

### Manual Integration Method:
1. **In HA**: Settings → Devices & Services → Add Integration
2. **Search**: "ESPHome"  
3. **Host**: Use Guition's IP address (check router or device logs)
4. **Port**: 6053 (default ESPHome API port)

## 🌡️ **Zigbee Planning (For Later)**

When you bring your Zigbee coordinator to the weekend house:

### Hardware Setup:
```bash
# Connect Zigbee coordinator to Orange Pi USB port
# Check if detected:
docker exec -it homeassistant ls /dev/tty*
# Should show /dev/ttyUSB0 or similar
```

### Home Assistant Integration:
```yaml
# Add to HA Container with device mapping:
docker run -d \
  --name homeassistant \
  --privileged \
  --restart=unless-stopped \
  -e TZ=Europe/London \
  -v /path/to/config:/config \
  --device /dev/ttyUSB0:/dev/ttyUSB0 \  # ← Add this line
  --network=host \
  ghcr.io/homeassistant/home-assistant:stable
```

Then in HA:
1. **Settings → Devices & Services → Add Integration**
2. **Search "ZHA"** (Zigbee Home Automation)
3. **Select USB path**: /dev/ttyUSB0
4. **Follow setup wizard**

## 📦 **Simplified Shopping List (No HA Setup Needed!)**

| Item | Qty | Price | Purpose | Status |
|------|-----|-------|---------|--------|
| Orange Pi + HA | 1 | $0 | ✅ You have this! | Ready |
| Zigbee Coordinator | 1 | $15 | Temperature sensors | Bring to weekend house |
| Aqara Temp Sensors | 4 | $48 | Per room monitoring | Order for weekend house |
| Sonoff Smart Switches | 4 | $32 | Valve control | Order for installation |
| **Total** | | **$95** | | 87% savings! |

## 🔄 **Development Workflow**

### At Home (Your Current Location):
```bash
# 1. Develop and test configurations
esphome compile test_existing_ha.yaml

# 2. Flash firmware to Guition panel  
esphome upload test_existing_ha.yaml --device COM7

# 3. Test configuration changes
esphome logs test_existing_ha.yaml --device COM7
```

### At Weekend House:
```bash
# 1. Connect Guition to weekend house WiFi (already configured)
# 2. Panel automatically connects to HA at 192.168.1.64:8123
# 3. Monitor and control from HA dashboard
# 4. OTA updates work over WiFi for future changes
```

## 🚀 **Immediate Next Steps**

### Step 1: Prepare Configuration
- [ ] Update WiFi credentials in `test_existing_ha.yaml`
- [ ] Generate API encryption key: `openssl rand -hex 32`
- [ ] Update configuration with encryption key

### Step 2: Flash and Test Locally
```bash
# Test compilation
esphome compile test_existing_ha.yaml

# Flash to device
esphome upload test_existing_ha.yaml --device COM7

# Verify it boots and shows WiFi info
esphome logs test_existing_ha.yaml --device COM7
```

### Step 3: Test at Weekend House
- [ ] Take Guition panel to weekend house
- [ ] Power up, should connect to WiFi automatically
- [ ] Check HA for auto-discovered device
- [ ] Test basic controls from HA dashboard

### Step 4: Expand System
- [ ] Bring Zigbee coordinator to weekend house
- [ ] Order temperature sensors for delivery there
- [ ] Plan smart switch installation for heating valves

## 💡 **Pro Tips for Container Setup**

1. **OTA Updates**: Work perfectly once device is on network
2. **API Integration**: More reliable than add-on for remote locations
3. **Backup Strategy**: Export ESPHome configs to version control
4. **Remote Access**: Set up VPN or HA Cloud for remote monitoring
5. **Power Management**: Consider UPS for Orange Pi in weekend house

This setup is actually **ideal** for a weekend house - simple, reliable, and easy to manage remotely! 🏡✨