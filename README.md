# Native Device Inspector

A Flutter application built to explore native Android and iOS capabilities through direct integration with Kotlin and Swift.

The project demonstrates how Flutter applications can communicate with platform-specific APIs, access device capabilities, receive native events in real time, and expose them through a unified Dart interface.

> This project intentionally avoids relying on Flutter plugins for its core native integrations. The goal is to implement and understand the communication between Flutter, Android, and iOS directly.

---

## 🎯 Project Goals

The main goal of this project is to explore Flutter native interoperability.

The application demonstrates:

- Flutter ↔ Kotlin communication
- Flutter ↔ Swift communication
- Native API access
- Real-time native event streams
- Android and iOS platform differences
- Device hardware and capability detection
- Native permissions handling
- Native lifecycle management
- Error propagation between native code and Dart
- Typed communication between Flutter and native platforms

---

## 📱 Features

### Device Information

Displays general information about the physical device, including:

- Manufacturer
- Device model
- Operating system
- OS version
- Android API level
- Processor architecture
- Total memory
- Available memory
- Total storage
- Available storage

---

### Battery

Displays and monitors:

- Current battery level
- Charging status
- Power source
- Battery state
- Power-saving mode

Battery changes can be propagated from the native platform to Flutter in real time.

---

### Connectivity

Displays information about:

- Wi-Fi
- Bluetooth
- Bluetooth Low Energy
- NFC
- Cellular connectivity
- GPS and location capabilities

Capabilities are represented with explicit states such as:

- Supported
- Unsupported
- Enabled
- Disabled
- Permission required
- Restricted

---

### Biometrics & Security

Detects native authentication capabilities such as:

- Biometric authentication availability
- Fingerprint support
- Face authentication support
- Enrolled biometrics
- Device authentication availability

The application can also trigger a native biometric authentication flow directly from Flutter.

---

### Sensors

Provides access to device sensors such as:

- Accelerometer
- Gyroscope
- Magnetometer
- Proximity sensor
- Ambient light sensor

---

### Live Device Monitor

A dedicated screen displays real-time native events.

Examples include:

- Battery changes
- Charging state
- Device orientation
- Accelerometer data
- Gyroscope data
- Proximity sensor events
- Connectivity changes

Native listeners are activated only when necessary and disposed when they are no longer being observed.

---

## 🏗 Architecture

The project separates the Flutter application from platform-specific implementations.

```text
Flutter UI
    │
    ▼
State Management
    │
    ▼
Device Repository
    │
    ▼
Native Device API
    │
    ├───────────────┐
    ▼               ▼
 Android           iOS
 Kotlin            Swift
    │               │
    ▼               ▼
Android APIs      iOS Frameworks
```

Flutter exposes a unified interface while Android and iOS provide their own platform-specific implementations.

---

## 🔄 Native Communication

The project explores different communication mechanisms between Flutter and native code.

### MethodChannel

Used for request-response operations.

Examples:

```text
getDeviceInfo()
getStorageInfo()
getBiometricCapabilities()
```

Flow:

```text
Flutter
   ↓
Native API request
   ↓
Kotlin / Swift
   ↓
Platform API
   ↓
Result
   ↓
Flutter
```

---

### EventChannel

Used for continuous native events.

Examples:

```text
Battery events
Sensor events
Connectivity events
```

Flow:

```text
Android / iOS Event
        ↓
Native Listener
        ↓
EventChannel
        ↓
Dart Stream
        ↓
State Management
        ↓
Flutter UI
```

---

### Pigeon

The project may also use Pigeon to provide type-safe communication between:

```text
Dart
Kotlin
Swift
```

This reduces manual channel handling and creates explicit contracts between Flutter and native implementations.

---

## ⚡ State Management

The project uses Riverpod for managing asynchronous state and native event streams.

Examples:

```text
deviceInfoProvider
batteryProvider
connectivityProvider
bluetoothProvider
sensorProvider
```

Native event streams can be exposed through Riverpod using `StreamProvider`.

The architecture intentionally keeps state management simple so the primary focus remains native interoperability.

---

## 🧭 Navigation

The application uses a simple navigation structure.

Main sections:

```text
Overview
Hardware
Connectivity
Security
```

Additional screens include:

```text
Live Monitor
Sensor Details
Connectivity Details
```

The project intentionally avoids unnecessary routing complexity.

---

## 🤖 Android

The Android implementation is written in Kotlin.

Native APIs explored by the project include concepts related to:

- Device information
- BatteryManager
- BroadcastReceiver
- SensorManager
- Bluetooth APIs
- Biometric APIs
- Connectivity
- Permissions
- Android lifecycle

---

## 🍎 iOS

The iOS implementation is written in Swift.

Native frameworks explored by the project include:

- UIDevice
- CoreMotion
- CoreBluetooth
- LocalAuthentication
- Network
- NotificationCenter
- iOS lifecycle APIs

---

## 🔐 Permissions

The project handles different native capability states explicitly.

A feature may be:

```text
Available
Unavailable
Enabled
Disabled
Permission Required
Restricted
```

This avoids treating every unavailable feature as a simple boolean value.

Android permissions are handled through platform-specific APIs and configuration in:

```text
AndroidManifest.xml
```

iOS permissions and usage descriptions are configured through:

```text
Info.plist
```

---

## ♻️ Lifecycle Management

Native listeners and hardware resources are managed according to the application lifecycle.

For example:

```text
Live Monitor opened
        ↓
Native sensors registered

Live Monitor closed
        ↓
Native sensors unregistered
```

This prevents unnecessary background processing and battery consumption.

---

## ❌ Error Handling

Native errors are propagated to Dart and mapped into explicit application errors.

Examples:

```text
PermissionDeniedException

FeatureUnavailableException

PlatformNotSupportedException

NativeCommunicationException
```

The UI can then represent each situation appropriately instead of displaying generic errors.

---

## 🧪 Testing

The project aims to cover multiple layers.

### Flutter

- Unit tests
- Repository tests
- Provider tests
- Native API mocks

### Android

- Kotlin native integration tests

### iOS

- Swift native integration tests

---

## 🧩 Flutter Plugin Architecture

As the project evolves, the native integration layer can be extracted into a standalone Flutter plugin.

```text
native-device-inspector-app
            │
            ▼
native-device-inspector-plugin
            │
       ┌────┴────┐
       ▼         ▼
    Kotlin      Swift
       │         │
       ▼         ▼
   Android      iOS
```

This allows the application itself to act as a showcase for a reusable native Flutter plugin.

---

## 🚫 Why Not Use Existing Flutter Plugins?

Several existing Flutter packages already provide access to device information, battery status, connectivity, and sensors.

This project intentionally implements these integrations directly using Kotlin and Swift.

The purpose is not to replace existing Flutter plugins.

The purpose is to explore and demonstrate:

- Flutter platform interoperability
- Native mobile development
- Platform-specific APIs
- Event-driven native communication
- Plugin architecture
- Cross-platform abstraction

---

## 🛠 Tech Stack

```text
Flutter
Dart
Kotlin
Swift
Riverpod
Platform Channels
Event Channels
Pigeon
Android SDK
iOS SDK
```

---

## 🚀 Roadmap

- [ ] Device information
- [ ] Battery monitoring
- [ ] Connectivity information
- [ ] Bluetooth capabilities
- [ ] Biometric authentication
- [ ] Sensor detection
- [ ] Live sensor monitoring
- [ ] Native lifecycle management
- [ ] Platform-specific permission handling
- [ ] Typed native APIs with Pigeon
- [ ] Android native tests
- [ ] iOS native tests
- [ ] Extract native layer into a reusable Flutter plugin

---

## 📚 What This Project Demonstrates

This project is primarily an engineering study focused on advanced Flutter development.

It demonstrates that Flutter can act as the cross-platform UI layer while still allowing developers to work directly with the underlying Android and iOS platforms when necessary.

The main objective is to go beyond building applications exclusively in Dart and explore Flutter from a mobile engineering perspective.

```text
Flutter Developer
        ↓
Flutter + Native Integration
        ↓
Android + iOS knowledge
        ↓
Mobile Engineer
```
