# Guition XH-S3E Hardware Specifications

## ESP32-S3-WROOM-1E Module (XH-S3E) Details:

### Key Hardware Specifications:
- **MCU**: ESP32-S3 (Dual-core Xtensa LX7 @ 240MHz)
- **Flash**: 16MB (Quad SPI)
- **PSRAM**: 8MB (Octal SPI PSRAM)
- **WiFi**: 802.11 b/g/n (2.4GHz)
- **Bluetooth**: Bluetooth 5 (LE)
- **Display Interface**: 4.0" TFT LCD (480x480 RGB)
- **Touch**: Capacitive touch (GT911)
- **Built-in Relay**: GPIO40 output

### Pin Configuration Differences:
The XH-S3E differs from standard ESP32-S3-DevKitC-1:

```
Display Interface:
├── SPI CLK: GPIO48
├── SPI MOSI: GPIO47  
├── SPI CS: GPIO39
├── DC: GPIO4
├── RST: GPIO5
└── Backlight: GPIO38

Touch Interface (I2C):
├── SDA: GPIO19
├── SCL: GPIO45
├── INT: GPIO18
└── RST: GPIO38

Built-in Hardware:
├── Relay Control: GPIO40
├── Status LED: GPIO2
└── Boot Button: GPIO0
```

### Memory Configuration:
- **Flash Mode**: DIO (Dual I/O)
- **Flash Speed**: 80MHz
- **PSRAM Mode**: OPI (Octal Peripheral Interface)  
- **PSRAM Speed**: 80MHz

### Compilation Issues Resolution:
The ESP-IDF compilation errors are likely due to:
1. **Framework Version Mismatch**: XH-S3E requires specific ESP-IDF version
2. **PSRAM Configuration**: Octal PSRAM needs specific settings
3. **Board Definition**: Non-standard board requires custom configuration

### Recommended ESPHome Configuration:
```yaml
esp32:
  board: esp32-s3-devkitc-1  # Closest match
  variant: esp32s3
  flash_size: 16MB
  framework:
    type: esp-idf
    # Let ESPHome choose compatible version
    
psram:
  mode: octal
  speed: 80MHz

platformio_options:
  board_build.flash_mode: dio
  board_build.flash_size: 16MB
  board_build.psram_type: opi
```

### Alternative Approach:
If ESP-IDF continues failing, we can:
1. **Use Arduino Framework**: Less features but more stable
2. **Flash existing Guition firmware**: Build on their working base
3. **Use PlatformIO directly**: Bypass ESPHome compilation issues

The key is that your XH-S3E is a specialized board with specific hardware configuration that may need custom board definitions.