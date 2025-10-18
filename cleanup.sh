#!/bin/bash
# Project cleanup and organization script

echo "🧹 Cleaning up Weekend House Thermostat Project..."

# Create directory structure
mkdir -p docs configs archive hardware home_assistant

# Move documentation files
echo "📚 Moving documentation..."
mv PROJECT_STATUS.md docs/ 2>/dev/null
mv WEEKEND_HOUSE_SETUP.md docs/ 2>/dev/null
mv FLASHING_GUIDE.md docs/ 2>/dev/null
mv FLASH_SUCCESS.md docs/ 2>/dev/null
mv INTERFACE_EXPLORATION.md docs/ 2>/dev/null
mv SOLUTIONS.md docs/ 2>/dev/null
mv QUICK_START.md docs/ 2>/dev/null
mv SHOPPING_LIST.md docs/ 2>/dev/null

# Move hardware documentation
echo "🔧 Moving hardware specifications..."
mv XH_S3E_HARDWARE_INFO.md hardware/ 2>/dev/null
mv HARDWARE_REALITY.md hardware/ 2>/dev/null
mv GPIO_INFO.md hardware/ 2>/dev/null
mv FUT035S_RGB_SETUP.md hardware/ 2>/dev/null
mv MIBOXER_ZB-BOX3_SETUP.md hardware/ 2>/dev/null
mv ZIGBEE_INTEGRATION.md hardware/ 2>/dev/null

# Move Home Assistant configurations
echo "🏠 Moving Home Assistant configs..."
mv home_assistant_config.yaml home_assistant/ 2>/dev/null
mv home_assistant_thermostat.yaml home_assistant/ 2>/dev/null
mv HA_INTEGRATION_GUIDE.md home_assistant/ 2>/dev/null
mv EXISTING_HA_INTEGRATION.md home_assistant/ 2>/dev/null
mv ORANGE_PI_SETUP.md home_assistant/ 2>/dev/null

# Move working configurations
echo "⚙️ Moving working configurations..."
mv smart_home_panel.yaml configs/ 2>/dev/null
mv floor_heating_main.yaml configs/ 2>/dev/null
mv floor_heating_ha_integration.yaml configs/ 2>/dev/null

# Archive test and experimental files
echo "📦 Archiving test files..."
mv test_*.yaml archive/ 2>/dev/null
mv simple_thermostat.yaml archive/ 2>/dev/null
mv weekend_thermostat.yaml archive/ 2>/dev/null

# Replace old README with new organized one
echo "📝 Updating README..."
mv README.md archive/README_old.md 2>/dev/null
mv README_NEW.md README.md 2>/dev/null

# Create index files for each directory
echo "📋 Creating directory indexes..."

cat > docs/README.md << 'EOF'
# Documentation

## Setup Guides
- [PROJECT_STATUS.md](PROJECT_STATUS.md) - Current project status and next steps
- [WEEKEND_HOUSE_SETUP.md](WEEKEND_HOUSE_SETUP.md) - Complete deployment guide
- [FLASHING_GUIDE.md](FLASHING_GUIDE.md) - Firmware flashing instructions
- [SOLUTIONS.md](SOLUTIONS.md) - Alternative approaches and troubleshooting

## User Guides
- [INTERFACE_EXPLORATION.md](INTERFACE_EXPLORATION.md) - Display interface navigation
- [SHOPPING_LIST.md](SHOPPING_LIST.md) - Required components
- [QUICK_START.md](QUICK_START.md) - Quick deployment guide
EOF

cat > hardware/README.md << 'EOF'
# Hardware Documentation

## Device Specifications
- [XH_S3E_HARDWARE_INFO.md](XH_S3E_HARDWARE_INFO.md) - Guition display specifications
- [HARDWARE_REALITY.md](HARDWARE_REALITY.md) - Actual hardware capabilities
- [GPIO_INFO.md](GPIO_INFO.md) - Pin configurations

## Integration Guides
- [FUT035S_RGB_SETUP.md](FUT035S_RGB_SETUP.md) - Lighting control setup
- [MIBOXER_ZB-BOX3_SETUP.md](MIBOXER_ZB-BOX3_SETUP.md) - Zigbee coordinator setup
- [ZIGBEE_INTEGRATION.md](ZIGBEE_INTEGRATION.md) - Sensor integration
EOF

cat > home_assistant/README.md << 'EOF'
# Home Assistant Integration

## Configuration Files
- [home_assistant_config.yaml](home_assistant_config.yaml) - Basic HA setup
- [home_assistant_thermostat.yaml](home_assistant_thermostat.yaml) - Climate control

## Setup Guides
- [HA_INTEGRATION_GUIDE.md](HA_INTEGRATION_GUIDE.md) - Integration steps
- [EXISTING_HA_INTEGRATION.md](EXISTING_HA_INTEGRATION.md) - Using existing setup
- [ORANGE_PI_SETUP.md](ORANGE_PI_SETUP.md) - Container deployment
EOF

cat > configs/README.md << 'EOF'
# Working Configurations

## ESPHome Configurations
- [smart_home_panel.yaml](smart_home_panel.yaml) - Multi-room thermostat
- [floor_heating_main.yaml](floor_heating_main.yaml) - Main thermostat config
- [floor_heating_ha_integration.yaml](floor_heating_ha_integration.yaml) - HA integration

## Usage
These are the proven configurations ready for deployment.
EOF

cat > archive/README.md << 'EOF'
# Archive

This directory contains experimental configurations and old test files.

## Test Configurations
- Various test_*.yaml files - ESP-IDF compilation attempts
- simple_thermostat.yaml - Arduino framework attempt
- weekend_thermostat.yaml - Custom firmware attempt

## Old Documentation
- README_old.md - Original project README

These files are kept for reference but are not part of the main project.
EOF

echo "✅ Project cleanup complete!"
echo ""
echo "📁 New structure:"
echo "├── README.md                 # Main project overview"
echo "├── docs/                     # All documentation"
echo "├── configs/                  # Working ESPHome configurations"  
echo "├── hardware/                 # Hardware specs and guides"
echo "├── home_assistant/           # HA integration files"
echo "└── archive/                  # Old test files and experiments"
echo ""
echo "🎯 Ready for weekend house deployment!"