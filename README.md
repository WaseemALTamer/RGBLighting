<div align="center">
  <img src="Docs/Nova_no_bg_550x550.png" alt="Nova RGB Lighting" width="150"/>
  
  # Nova RGB Lighting
  
  **A comprehensive, cross-platform RGB lighting control system with firmware, mobile app, and web interface**
  
  [![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
  
  <p align="center">
    <img src="Docs/rainbow_effect.gif" width="300" alt="Rainbow Effect Demo"/>
    <img src="Docs/breathing_effect.gif" width="300" alt="Breathing Effect Demo"/>
  </p>
</div>

---

## Overview

Nova RGB Lighting is a complete ecosystem for controlling addressable RGB LED strips. It consists of:

- **ESP32 Firmware** - Arduino-based firmware with built-in web server and WiFi management
- **Flutter Mobile App** - Cross-platform mobile/desktop application (Android, iOS, Windows)
- **Python SDK** - Programmatic control via UDP protocol
- **Web Interface** - Browser-based control panel
- **Multi-language Protocol** - Unified protocol implementation across C, Python, Dart, and JavaScript

---

## Features

- 🌈 **Rich Effect Library** - Rainbow, Breathing, Wave, Color Cycle, Fire, Twinkle, Scanner, and more
- 📡 **Wireless Control** - UDP-based protocol for low-latency communication
- 🌐 **Web Interface** - Built-in HTTP server for browser control
- 🎨 **Color Control** - 5-color palette support per effect
- ⚡ **Real-time Updates** - Smooth transitions with configurable easing
- 🔧 **Sequence Management** - Boot sequences, custom patterns, and system effects
- 💾 **Persistent Configuration** - WiFi credentials and settings storage
- 📱 **Cross-Platform** - Control from mobile, desktop, or web

---

## Architecture

### High-Level System Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                     Control Clients                         │
├──────────────────┬──────────────────┬───────────────────────┤
│  Flutter App     │   Web Browser    │   Python SDK          │
│  (Mobile/Desktop)│   (HTTP Server)  │   (UDP Protocol)      │
└────────┬─────────┴────────┬─────────┴──────────┬────────────┘
         │                  │                    │
         │   UDP (Binary)   │   HTTP/JSON        │   UDP (Binary)
         │                  │                    │
┌────────▼──────────────────▼────────────────────▼────────────┐
│                    ESP32 Firmware                           │
├─────────────────────────────────────────────────────────────┤
│  Protocol Handler  →  Event Dispatcher  →  Sequence Manager │
│         ↓                    ↓                    ↓         │
│  WiFi Manager   →   Lighting Manager   →  LED Controller    │
│         ↓                    ↓                    ↓         │
│                    Network Services                         │
└─────────────────────────────────────────────────────────────┘
                              │
                        GPIO Pins
                              ↓
                    ┌─────────────────┐
                    │  Addressable    │
                    │  RGB LED Strip  │
                    └─────────────────┘
```

---

## Firmware Architecture

The ESP32 firmware follows a modular, event-driven architecture with clear separation of concerns.

### Core Components

#### 1. **Protocol Layer** (`protocol.h`, `protocol.c`)
- Auto-generated from Python protocol definition
- Handles binary message encoding/decoding
- Supports nested messages with content types
- Little-endian byte order for efficiency

#### 2. **Network Layer**
- **WiFi Manager** (`network_wifi.cpp`) - Connection management and reconnection logic
- **HTTP Server** (`network_http_server.cpp`) - Web interface and REST API
- **UDP Listener** - Receives control commands from apps

#### 3. **Lighting Engine**
- **Lighting Manager** (`lighting_manager.cpp`) - Orchestrates LED updates
- **LED Controller** (`led_controller.cpp`) - Direct GPIO control via FastLED
- **Sequence System** (`sequence_manager.cpp`) - Effect lifecycle management

#### 4. **Effect Sequences**
Each effect is implemented as a separate module:
- `sequence_rainbow` - Color wheel rotation
- `sequence_breathing` - Smooth brightness pulsing
- `sequence_wave` - Traveling wave pattern
- `sequence_color_cycle` - Multi-color cycling
- `sequence_boot` - Startup animation

#### 5. **Tick System**
- **Tick Controller** (`tick_controller.h`) - Central timing system
- **Transition Easing** (`transition_ease_in_out.h`) - Smooth interpolation
- **Transition Uniform** (`transition_uniform.h`) - Linear transitions

### Firmware Data Flow

```
Incoming UDP Packet
        ↓
[Protocol Decoder]
        ↓
[Event Dispatcher] ──→ Route by Content Type
        ↓
[Event Handlers]
   ├─ SetSequence → SequenceManager
   ├─ SetBrightness → LightingManager
   ├─ RGBStream → LED Controller
   └─ SetDeviceStatus → System Manager
        ↓
[Sequence System] ← Tick Loop (100Hz)
        ↓
[Lighting Manager] ← Updates LED buffer
        ↓
[LED Controller] → GPIO Output (FastLED)
        ↓
Physical LED Strip
```

---

## Protocol Specification

### Message Structure

All messages follow a unified binary format with the following envelope:

```
┌──────────────┬─────────────────────────────────────────┐
│  Envelope    │  Content (Type-dependent)               │
│  (80 bytes)  │                                         │
└──────────────┴─────────────────────────────────────────┘
```

**Envelope Fields:**
- `version` (1 byte) - Protocol version
- `device_name` (64 bytes) - Target device identifier
- `mac_address` (6 bytes) - MAC address
- `time_stamp` (8 bytes) - Unix timestamp (float64)
- `is_encrypted` (1 byte) - Encryption flag (reserved)
- `content_type` (1 byte) - Message type identifier

### Content Types

| Type | ID | Description |
|------|----|-----------| 
| `NONE` | 0 | Empty/keepalive message |
| `BYTES_STREAM` | 1 | Raw binary data |
| `MESSAGE` | 2 | Generic message container |
| `COMMAND` | 3 | Command with sequence number |
| `INFORMATION` | 4 | Device info response |
| `DISCOVERY` | 5 | Device discovery ping |
| `WIFI_CONNECT` | 6 | WiFi credentials |
| `SET_DEVICE_STATUS` | 7 | Device state change |
| `SET_DEVICE_NAME` | 8 | Rename device |
| `SET_DATE_TIME` | 9 | Sync time |
| `SET_SEQUENCE` | 10 | Start effect sequence |
| `SET_SETTING` | 11 | Configuration update |
| `SET_BRIGHTNESS` | 12 | Brightness control |
| `RGB_STREAM` | 13 | Direct RGB values |

### Effect Sequences

The protocol supports 16 pre-defined sequence types:

```cpp
enum SequenceType {
    NONE = 0,
    RAINBOW = 1,      // Color wheel rotation
    BREATHING = 2,    // Pulsing brightness
    WAVE = 3,         // Traveling wave
    COLOR_CYCLE = 4,  // Multi-color cycling
    SLEEP = 5,        // Dim to off
    WAKEUP = 6,       // Fade in
    COLOR_WIPE = 7,   // Progressive color fill
    CHASE = 8,        // Running lights
    PULSE = 9,        // Sharp on/off pulses
    FIRE = 10,        // Random fire effect
    TWINKLE = 11,     // Random sparkle
    SCANNER = 12,     // Back-and-forth scan
    PROGRESS = 13,    // Progress bar
    ALERT = 14,       // Attention pattern
    DANGER = 15,      // Emergency pattern
    NOTIFICATION = 16 // Notification alert
};
```

---

## Project Structure

```
RGBLighting/
├── app/                          # Flutter cross-platform application
│   ├── lib/
│   │   ├── main.dart            # Application entry point
│   │   ├── network/             # Network communication
│   │   │   ├── network_manager.dart  # UDP socket management
│   │   │   └── protocol.dart         # Generated protocol (Dart)
│   │   ├── systems_manager.dart      # System coordination
│   │   ├── settings.dart        # App settings
│   │   └── ui/                  # User interface
│   │       ├── main_window.dart
│   │       ├── pages/
│   │       │   └── page_home.dart
│   │       ├── containers/
│   │       │   ├── color_canvas.dart
│   │       │   └── buttons/
│   │       └── shared_data.dart
│   └── pubspec.yaml
│
├── firmware/                     # ESP32 Arduino firmware
│   ├── RGBLighting/
│   │   └── main/
│   │       ├── main.ino                    # Entry point
│   │       ├── config.h / config.cpp       # Configuration
│   │       ├── protocol.h / protocol.c     # Generated protocol (C)
│   │       ├── protocol_event_handler.*    # Message handlers
│   │       ├── protocol_event_dispatcher.* # Event routing
│   │       ├── network_wifi.*              # WiFi management
│   │       ├── network_http_server.*       # Web server
│   │       ├── lighting_manager.*          # LED orchestration
│   │       ├── led_controller.*            # GPIO control
│   │       ├── sequence_manager.*          # Effect lifecycle
│   │       ├── sequence_*.cpp              # Effect implementations
│   │       └── tick_system/                # Timing system
│   └── data/                      # Web interface files
│       ├── index.html
│       ├── controller.html
│       └── protocol.js            # Generated protocol (JS)
│
├── protocol/                     # Protocol definition and generators
│   ├── protocol.py               # Python protocol source (master)
│   ├── generate_c.py             # C code generator
│   ├── generate_dart.py          # Dart code generator
│   ├── genearte_js.py            # JavaScript code generator
│   └── generate_event_handler_embeded_cpp.py
│
├── generated/                    # Generated protocol files (auto-created)
│   ├── protocol.c / protocol.h
│   ├── protocol.dart
│   ├── protocol.js
│   └── protocol_event_dispatcher.*
│
└── Docs/                         # Documentation and assets
    ├── Nova_no_bg_550x550.png    # Project logo
    ├── rainbow_effect.gif
    ├── breathing_effect.gif
    ├── network.png               # Network architecture
    ├── lighting_manager.png
    ├── sequence_manager_2.png
    ├── python_sdk.png
    └── Other/
        ├── LedManager.png
        └── sequence_manager.png
```

---

## Protocol Code Generation

The protocol is defined once in Python and automatically generates implementations for all target languages.

### Workflow

1. **Define Protocol** - Edit `protocol/protocol.py`
2. **Generate Code** - Run generators:
   ```bash
   python protocol/generate_c.py        # C/C++ (firmware)
   python protocol/generate_dart.py     # Dart (Flutter app)
   python protocol/genearte_js.py       # JavaScript (web)
   ```
3. **Generated Files** - Automatically placed in:
   - `firmware/RGBLighting/main/protocol.{h,c}`
   - `app/lib/network/protocol.dart`
   - `firmware/data/protocol.js`

### Benefits

- ✅ **Single Source of Truth** - Protocol defined in one place
- ✅ **Type Safety** - Consistent across all languages
- ✅ **Automatic Updates** - Regenerate on protocol changes
- ✅ **No Manual Sync** - Prevents implementation drift

---

## Getting Started

### Hardware Requirements

- **ESP32 Development Board** (e.g., ESP32-WROOM-32)
- **Addressable RGB LED Strip** (WS2812B, SK6812, etc.)
- **Power Supply** (appropriate for LED count)
- **Jumper Wires** / PCB for connections

### Firmware Setup

1. **Install Arduino IDE** with ESP32 support
2. **Install FastLED Library**:
   ```
   Arduino IDE → Sketch → Include Library → Manage Libraries → Search "FastLED"
   ```
3. **Configure Settings** in `firmware/RGBLighting/main/config.h`:
   ```cpp
   #define LED_PIN 13
   #define LEDS_NUMBER 60
   #define COLOR_ORDER GRB
   #define WIFI_SSID "YourWiFi"
   #define WIFI_PASSWORD "YourPassword"
   ```
4. **Upload Firmware**:
   ```bash
   firmware/build.bat    # Build
   firmware/upload.bat   # Upload to ESP32
   ```
5. **Upload Web Interface** (optional):
   ```bash
   firmware/upload_data.bat
   ```

### Flutter App Setup

1. **Install Flutter SDK** ([flutter.dev](https://flutter.dev))
2. **Navigate to app directory**:
   ```bash
   cd app
   ```
3. **Get dependencies**:
   ```bash
   flutter pub get
   ```
4. **Run the app**:
   ```bash
   flutter run -d windows    # Windows desktop
   flutter run -d android    # Android device
   flutter run -d ios        # iOS device
   ```

### Python SDK Usage

```python
import socket
from protocol import *

# Connect to ESP32
sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
esp32_ip = "192.168.1.100"
port = 4210

# Create sequence command with nested content
cmd = SetSequence()
cmd.sequence = SequenceType.RAINBOW
cmd.speed = 1.5
cmd.color_one = 0xFF0000  # Red
cmd.color_two = 0x00FF00  # Green
cmd.color_three = 0x0000FF  # Blue

# Wrap in Command envelope
command = Command()
command.content_type = ContentType.SET_SEQUENCE
command.content = cmd

# Wrap Command in Message envelope (required for transmission)
message = Message(content_type=ContentType.COMMAND, content=command)

# Encode and send
data = message.to_bytes()
crc = crc32(data)
packet = crc.to_bytes(4, 'little') + data

sock.sendto(packet, (esp32_ip, port))
```

**Direct RGB Stream Example:**

```python
import socket
from protocol import *

sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
esp32_ip = "192.168.1.100"
port = 4210

# Create RGB stream with direct color values
rgb_data = RGBStream(
    starting_led=0,
    transition_duration=2,
    content=BytesStream(content=[255, 192, 192] * 150)  # RGB values for 150 LEDs
)

# Wrap in Command
command = Command(
    content_type=ContentType.RGB_STREAM,
    content=rgb_data
)

# Wrap Command in Message envelope
message = Message(
    content_type=ContentType.COMMAND,
    content=command
)

# Encode and send
data = message.to_bytes()
crc = crc32(data)
packet = crc.to_bytes(4, 'little') + data

sock.sendto(packet, (esp32_ip, port))
```

### Web Interface

1. **Upload web files** to ESP32 using `upload_data.bat`
2. **Find ESP32 IP** from serial monitor
3. **Open browser** and navigate to `http://<esp32-ip>`
4. **Control lights** from the web UI

---

## Effect Demonstrations

### Rainbow Effect
![Rainbow Effect](Docs/rainbow_effect.gif)

Smooth color wheel rotation across the LED strip. Speed and color palette are configurable.

### Breathing Effect
![Breathing Effect](Docs/breathing_effect.gif)

Gentle pulsing brightness effect, perfect for ambient lighting.

---

## Architecture Diagrams

### Network Topology
![Network Architecture](Docs/network.png)

### Lighting Manager
![Lighting Manager](Docs/lighting_manager.png)

### Sequence Manager
![Sequence Manager](Docs/sequence_manager_2.png)

### LED Controller
![LED Manager](Docs/Other/LedManager.png)

### Python SDK Integration
![Python SDK](Docs/python_sdk.png)

---

## Configuration

### Firmware Configuration (`config.h`)

```cpp
#define LED_PIN 13              // GPIO pin connected to LED data line
#define LEDS_NUMBER 60          // Number of LEDs in strip
#define COLOR_ORDER GRB         // Color order (GRB, RGB, BRG, etc.)
#define BRIGHTNESS 200          // Global brightness (0-255)

#define WIFI_SSID "YourNetwork"
#define WIFI_PASSWORD "YourPassword"
#define MDNS_NAME "novarbg"     // mDNS hostname (novarbg.local)

#define UPDATE_RATE 100         // Update frequency (Hz)
```

### App Configuration (`settings.dart`)

```dart
class AppSettings {
  static String deviceIp = "192.168.1.100";
  static int devicePort = 4210;
  static String deviceName = "Living Room";
}
```

---

## API Reference

### Sequence Control

**Set Sequence**
```cpp
SetSequence msg;
msg.sequence = SequenceType.RAINBOW;
msg.speed = 1.0;              // Speed multiplier (0.1 - 5.0)
msg.color_one = 0xFF0000;     // RGB color 1
msg.color_two = 0x00FF00;     // RGB color 2
msg.direction = 1;            // 0 = forward, 1 = reverse
```

**Set Brightness**
```cpp
SetBrightness msg;
msg.value = 200;              // Brightness (0-255)
msg.transition_duration = 0.5; // Fade time in seconds
```

**Direct RGB Stream**
```cpp
RGBStream msg;
msg.starting_led = 0;
msg.transition_duration = 0.0;
msg.content = [R, G, B, R, G, B, ...]; // RGB values for each LED
```

---

## Development

### Building Firmware

```bash
cd firmware
build.bat
```

### Flashing Firmware

```bash
upload.bat
```

### Running Tests

**Firmware Tests:**
```bash
cd firmware/RGBLighting/main/test
# Run PlatformIO tests
pio test
```

**Flutter App Tests:**
```bash
cd app
flutter test
```

---

## Troubleshooting

### LED Strip Not Lighting Up

1. **Check power supply** - Ensure adequate current for LED count
2. **Verify GPIO pin** - Check `LED_PIN` in `config.h`
3. **Confirm color order** - Try different `COLOR_ORDER` settings
4. **Check data line** - Ensure proper connection to LED data pin

### WiFi Connection Issues

1. **Serial monitor** - Check ESP32 serial output at 9600 baud
2. **Reset credentials** - Remove `WIFI_SSID` and `WIFI_PASSWORD` to trigger AP mode
3. **Check 2.4GHz** - ESP32 only supports 2.4GHz WiFi

### App Can't Connect

1. **Verify IP address** - Check ESP32 serial monitor for IP
2. **Firewall settings** - Ensure UDP port 4210 is open
3. **Network isolation** - Devices must be on same subnet

---

## Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

- **FastLED Library** - LED control and effects
- **Flutter Team** - Cross-platform framework
- **ESP32 Community** - Hardware support and libraries
- **Contributors** - Everyone who helped improve this project

---

## Support

For issues, questions, or suggestions:
- Open an issue on GitHub
- Check existing documentation
- Review code examples in the repository

---