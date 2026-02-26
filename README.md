# 🖱️ WiFi Mouse – Wireless Touchpad & Keyboard Controller

A powerful **WiFi Mouse (Wireless Touchpad + Keyboard Controller)** that allows you to control your laptop/PC cursor and type using your smartphone over the same WiFi network.

This app turns your mobile device into a **wireless touchpad, mouse, and keyboard**, providing smooth cursor control, scrolling, clicking, drag support, and keyboard input — all in real time.

---

## ✨ Features

* 🖱️ Move Cursor (Single Finger Move)
* 📜 Smooth Scrolling (Two Finger Swipe)
* 👆 Left Click (Double Tap)
* 🖐️ Drag & Select (Long Press + Move)
* ⌨️ Built-in Keyboard (Type directly on PC)
* 🔗 Auto Connection using WiFi (Same Network)
* ⚡ Low Latency Real-Time Control (Socket Based)
* 🎨 Clean and Modern UI
* 💻 Cross Platform Support (Android → Windows)

---

## 📱 App Preview

The app includes:

* Touchpad area for cursor control
* Scroll gestures
* Left & Right click buttons
* Integrated keyboard 
* Scroll speed controller

---

## 🏗️ Architecture

```
Smartphone (Flutter App)
        │
        │  WiFi (Socket/WebSocket)
        ▼
Go Server (PC/Laptop)
        │
        ▼
Controls System Mouse & Keyboard
```

---

## 🛠️ Tech Stack

### Mobile App

* Flutter
* Dart
* Gesture Detection
* Socket Communication

### Server (PC Side)

* Go (Golang)
* WebSocket
* mDNS (Device Discovery)
* OS Mouse & Keyboard Control

---

## 📂 Project Structure

```
wifi-mouse/
├── flutter-app/        # Flutter Mobile Application
│   ├── android/
│   ├── ios/
│   ├── lib/
│   ├── pubspec.yaml
│   └── README.md
│
├── go-server/          # Go WebSocket + mDNS Server (PC)
│   ├── main.go
│   ├── go.mod
│   └── README.md
│
└── README.md           # Root Documentation
```

---

## ⚙️ Installation & Setup (Complete Guide)

### 🔹 Step 1: Clone the Repository

```bash
git clone https://github.com/your-username/wifi-mouse.git
cd wifi-mouse
```

---

## 💻 Server Setup (Laptop/PC - Go Server)

> This server must be running on your laptop to control the mouse & keyboard.

### Step 2: Navigate to Go Server

```bash
cd go-server
```

### Step 3: Install Go Dependencies

```bash
go mod tidy
```

### Step 4: Run the Go Server

```bash
go run main.go
```

After running, the server will start listening for connections from the mobile app over WiFi.

---

## 📱 Mobile App Setup (Flutter)

### Step 5: Navigate to Flutter App

```bash
cd flutter-app
```

### Step 6: Install Flutter Dependencies

```bash
flutter pub get
```

### Step 7: Run the App

```bash
flutter run
```

---

## 🔌 How to Use

1. Connect your **phone and laptop to the same WiFi network**
2. Start the Go server on your laptop
3. Open the WiFi Mouse app on your phone
4. Connect to your laptop
5. Use:

  * Single finger → Move cursor
  * Two fingers → Scroll
  * Double tap → Left click
  * Long press + move → Drag
  * Keyboard icon (AppBar) → Type on PC

---

## 📋 Requirements

* Android Phone
* Windows/Linux/Mac Laptop (with Go installed)
* Same WiFi Network
* Flutter SDK
* Go (Golang) Installed

---

## 🎯 Use Cases

* Control laptop remotely from bed
* Wireless touchpad replacement
* Presentation control
* Remote coding/navigation
* Media control from distance

---

## 🔮 Future Improvements

* Right Click Gesture
* Multi-device connection
* File transfer support
* Custom gesture mapping
* Dark/Light theme toggle
* Bluetooth mode support

---

## 👨‍💻 Author

**Prathamesh Pimpare**
3rd Year Engineering Student
Flutter Developer | Full-Stack Enthusiast

---

## ⭐ Support

If you found this project useful, please consider giving it a ⭐ on GitHub.
It really helps and motivates further development!
