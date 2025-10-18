# 🏡 Enhanced Setup: FUT035S + RGB Visualization + ZB-BOX3

## 🛠️ **Your Updated Hardware Stack:**

### **Primary Lighting: FUT035S Dual White**
- **Type**: CCT (Color Temperature) controller
- **Features**: Warm/Cool white adjustment (2700K-6500K)
- **Use**: Main ceiling light control
- **Protocol**: Zigbee 3.0 via ZB-BOX3
- **Benefits**: Perfect for room ambiance

### **Temperature Visualization: RGB Controller** (Additional)
- **Purpose**: Visual temperature indication
- **Placement**: Under-cabinet, behind TV, or accent lighting
- **Function**: Color-coded temperature feedback
- **Integration**: Secondary Zigbee RGB controller

### **ZB-BOX3 Coordinator**
- **Manages**: Both FUT035S + RGB controller
- **Network**: Single Zigbee mesh
- **Integration**: Home Assistant via Zigbee2MQTT

## 🎯 **Smart Thermostat + Lighting System:**

### **Dual Lighting Control:**
```
Main Ceiling Light (FUT035S) → Comfort lighting based on time/temperature
RGB Accent Light → Temperature status visualization
Guition Display → Manual control interface
Temperature Sensors → Data input
```

### **FUT035S Integration:**

#### **Comfort Lighting Automation:**
```yaml
# Adaptive lighting based on temperature and time
automation:
  - alias: "Adaptive Ceiling Light"
    trigger:
      - platform: state
        entity_id: sensor.living_room_temperature
      - platform: time_pattern
        minutes: "/30"  # Update every 30 minutes
    action:
      - service: light.turn_on
        target:
          entity_id: light.fut035s_ceiling
        data:
          brightness: >
            {% set hour = now().hour %}
            {% if 6 <= hour < 9 %}
              255  # Bright morning
            {% elif 9 <= hour < 18 %}
              200  # Day
            {% elif 18 <= hour < 22 %}
              150  # Evening
            {% else %}
              50   # Night
            {% endif %}
          color_temp: >
            {% set temp = states('sensor.living_room_temperature') | float %}
            {% set hour = now().hour %}
            {% if temp < 18 %}
              {{ 153 }}  # Warm white (6500K) - energizing when cold
            {% elif temp > 24 %}
              {{ 454 }}  # Cool white (2200K) - calming when warm
            {% elif 6 <= hour < 18 %}
              {{ 250 }}  # Neutral (4000K) - daytime
            {% else %}
              {{ 400 }}  # Warm (2500K) - evening comfort
            {% endif %}

  - alias: "Heating Mode Lighting"
    trigger:
      - platform: state
        entity_id: climate.weekend_house_thermostat
        to: 'heat'
    action:
      - service: light.turn_on
        target:
          entity_id: light.fut035s_ceiling
        data:
          brightness: 180
          color_temp: 153  # Warm energizing light during heating
```

### **RGB Temperature Visualization:**

#### **Color-Coded Temperature Display:**
```yaml
# RGB accent lighting for temperature status
automation:
  - alias: "Temperature Color Visualization"
    trigger:
      - platform: state
        entity_id: sensor.living_room_temperature
      - platform: state
        entity_id: climate.weekend_house_thermostat
    action:
      - service: light.turn_on
        target:
          entity_id: light.rgb_accent_strip
        data:
          brightness: 120
          rgb_color: >
            {% set temp = states('sensor.living_room_temperature') | float %}
            {% set target = states('climate.weekend_house_thermostat') | float %}
            {% set diff = temp - target %}
            
            {% if states('climate.weekend_house_thermostat') == 'heat' %}
              [255, 100, 0]  # Orange - Actively heating
            {% elif diff < -2 %}
              [0, 0, 255]    # Blue - Much too cold
            {% elif diff < -1 %}
              [0, 150, 255]  # Light blue - Too cold
            {% elif diff < -0.5 %}
              [0, 255, 150]  # Cyan - Slightly cold
            {% elif diff > 2 %}
              [255, 0, 0]    # Red - Much too warm
            {% elif diff > 1 %}
              [255, 150, 0]  # Orange - Too warm
            {% elif diff > 0.5 %}
              [255, 255, 0]  # Yellow - Slightly warm
            {% else %}
              [0, 255, 0]    # Green - Perfect temperature
            {% endif %}

  - alias: "RGB Breathing Effect When Heating"
    trigger:
      - platform: state
        entity_id: climate.weekend_house_thermostat
        to: 'heat'
    action:
      - service: light.turn_on
        target:
          entity_id: light.rgb_accent_strip
        data:
          effect: "breathing"
          rgb_color: [255, 100, 0]  # Breathing orange
```

## 🎨 **Visual Temperature Legend:**

### **RGB Accent Light Colors:**
- 🔵 **Blue**: Much too cold (>2°C below target)
- 🟦 **Light Blue**: Too cold (1-2°C below)
- 🟢 **Green**: Perfect temperature (±0.5°C)
- 🟡 **Yellow**: Slightly warm (0.5-1°C above)
- 🟠 **Orange**: Too warm (1-2°C above) / Actively heating
- 🔴 **Red**: Much too warm (>2°C above target)

### **FUT035S Ceiling Light:**
- **Warm White** (2700K): Evening comfort / When too warm
- **Neutral White** (4000K): Daytime normal
- **Cool White** (6500K): Energizing when cold / Morning

## 🏠 **Complete Weekend House Setup:**

### **Lighting Zones:**
```yaml
# Living room lighting configuration
light:
  - platform: group
    name: "Living Room Lights"
    entities:
      - light.fut035s_ceiling        # Main comfort lighting
      - light.rgb_accent_strip       # Temperature visualization
      
# Scene configurations
scene:
  - name: "Arrival Mode"
    entities:
      light.fut035s_ceiling:
        state: on
        brightness: 200
        color_temp: 250  # Neutral white
      light.rgb_accent_strip:
        state: on
        rgb_color: [0, 255, 0]  # Green welcome
        
  - name: "Heating Mode"
    entities:
      light.fut035s_ceiling:
        state: on
        brightness: 180
        color_temp: 153  # Warm energizing
      light.rgb_accent_strip:
        state: on
        effect: "breathing"
        rgb_color: [255, 100, 0]  # Breathing orange
        
  - name: "Night Mode"
    entities:
      light.fut035s_ceiling:
        state: on
        brightness: 30
        color_temp: 454  # Very warm
      light.rgb_accent_strip:
        state: off
```

### **Guition Dashboard Integration:**
- **Main Display**: Temperature + target setting
- **Lighting Control**: FUT035S brightness/CCT
- **Status Indicator**: Current RGB accent color
- **Scene Buttons**: Quick lighting presets

## 🛒 **Shopping List for RGB Addition:**

### **RGB Controller Options:**
- **Zigbee RGB Controller**: €15-25 (Gledopto, MiBoxer)
- **RGB LED Strip**: €10-20 (5m WS2812B or similar)
- **Power Supply**: €8-15 (5V/12V depending on strip)
- **Aluminum Profile**: €5-10 (for under-cabinet mounting)

### **Installation Ideas:**
- **Under-cabinet strips**: Kitchen/living area accent
- **Behind TV/monitor**: Ambient bias lighting
- **Bookshelf strips**: Decorative + functional
- **Ceiling cove**: Indirect RGB accent

## 💡 **Pro Features You'll Have:**

### **Adaptive Lighting System:**
- ✅ **Circadian rhythm** lighting (FUT035S)
- ✅ **Temperature visualization** (RGB)
- ✅ **Heating status** indication
- ✅ **Time-based** adaptation
- ✅ **Manual control** via Guition
- ✅ **Scene presets** for different moods

### **Smart Thermostat Features:**
- ✅ **Visual temperature feedback**
- ✅ **Heating status** at a glance
- ✅ **Comfort lighting** integration
- ✅ **Energy visualization**
- ✅ **Arrival/departure** scenes

**This setup will be absolutely stunning - professional adaptive lighting PLUS visual temperature feedback! 🌈🏡**

**Where are you thinking of placing the RGB accent lighting for the best temperature visualization effect?** 💡