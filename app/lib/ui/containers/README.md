# UI Containers

This folder contains reusable UI container widgets for the RGB Lighting controller app.

## Purpose

Containers are self-contained UI components that encapsulate both layout and logic. They serve as building blocks for pages and screens throughout the application.

## Container Types

### Buttons
- **BrightnessOffButton** - Sends brightness=0 command with configured transition duration
- **BrightnessOnButton** - Sends brightness=255 command with configured transition duration
- **PowerButton** - Toggles device power state

### Color Controls
- **ColorWheel** - RGB color picker for setting custom colors
- **ColorSwatch** - Displays and selects from preset colors
- **ColorSlider** - Individual R/G/B channel sliders

### Sequence Controls
- **SequenceSelector** - Grid/list of available lighting sequences (rainbow, breathing, wave, etc.)
- **SequenceControls** - Speed, direction, and color controls for active sequence
- **SequencePreview** - Visual preview of selected sequence effect

### Settings Controls
- **BrightnessSlider** - Global brightness control with transition duration
- **TransitionDurationPicker** - Select transition speed (0.1s to 5.0s)
- **DeviceSettingsPanel** - Device name, status, and configuration options

### Status Indicators
- **ConnectionStatus** - Shows device connection state (connected/disconnecting/error)
- **DeviceStatusBadge** - Displays current device status (booting/normal/error)
- **LEDCountIndicator** - Shows number of LEDs in the strip

## Architecture Pattern

Containers follow these principles:
- **Stateless when possible** - Use `StatelessWidget` for simple controls
- **Stateful when needed** - Use `StatefulWidget` for interactive controls with internal state
- **Static configuration** - Pull default values from `Settings` class
- **Network actions** - Send protocol messages via `SystemsManager.network_manager`
- **Composable** - Containers can be nested and reused across multiple pages

## Usage Example

```dart
// Import a container
import 'containers/brightness_off_button.dart';

// Use in a page
Scaffold(
  body: Center(
    child: Column(
      children: [
        BrightnessOffButton(),
        BrightnessOnButton(),
        ColorWheel(),
      ],
    ),
  ),
)
```

## File Naming Convention

- One container per file
- Filename matches class name in snake_case (e.g., `brightness_off_button.dart` for `BrightnessOffButton`)
- Export the main widget class from each file
- Keep related containers grouped (all buttons together, all color controls together, etc.)