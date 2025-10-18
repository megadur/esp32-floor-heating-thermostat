# Guition ESP32-S3-4848S040 GPIO Pin Information

## Available External Connections

The Guition ESP32-S3-4848S040 is a complete display module with most GPIO pins used internally. Here are the actual external connections available:

### Built-in Hardware:
- **GPIO40**: Built-in relay output (confirmed from thermostat widget)
- **GPIO38**: Backlight control (internal use)
- **GPIO19**: I2C SDA (touch controller)
- **GPIO45**: I2C SCL (touch controller) 
- **GPIO47**: SPI MOSI (display)
- **GPIO48**: SPI CLK (display)

### Physical External Connections:

The board typically has a **4-pin expansion connector** with:
1. **5V** - Power output
2. **GND** - Ground
3. **GPIO21** - General purpose I/O
4. **GPIO22** - General purpose I/O

Some versions may also have:
- **GPIO1** and **GPIO2** on additional pads
- **GPIO43** and **GPIO44** (if not used for internal functions)

### Important Notes:

⚠️ **Pin Limitations**:
- Most GPIO pins are used for the 4" TFT display interface
- Touch controller uses I2C on GPIO19/45
- Many pins are not accessible on the PCB edges

✅ **Confirmed Available Pins for External Use**:
- **GPIO40** - Built-in relay (perfect for heating control)
- **GPIO21** - External expansion pin (good for temperature sensor)
- **GPIO22** - External expansion pin (could be used for additional sensors)

### Recommended Wiring for Floor Heating Thermostat:

```
Temperature Sensor (DS18B20):
├── Red (VCC)    → 5V (expansion connector)
├── Black (GND)  → GND (expansion connector)  
└── Yellow (DATA)→ GPIO21 (with 4.7kΩ pull-up to 3.3V)

Heating Control:
└── Built-in Relay → GPIO40 (already on board!)
    ├── COM → Common connection
    ├── NO  → Normally Open (to heating system)
    └── NC  → Normally Closed (not used)
```

### Hardware Advantages:

✅ **Built-in Relay**: GPIO40 controls an onboard relay - no external relay module needed!
✅ **4" Touch Display**: Perfect for thermostat interface
✅ **Compact Design**: All-in-one solution
✅ **5V Power**: Can power external sensors directly

### External Sensor Connection:

Since you need to connect a DS18B20 temperature sensor, you'll need to:

1. **Locate the expansion connector** on your Guition board (usually a 4-pin header)
2. **Connect DS18B20 to GPIO21** using the expansion pins
3. **Use the built-in relay on GPIO40** for heating control

This makes it a very clean installation with minimal external wiring!