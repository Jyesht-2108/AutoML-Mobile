# ⚡ ThreatForge Flutter - Quick Start (60 seconds)

## 🚀 Fastest Way to Run

### Step 1: Start Backend (Terminal 1)
```bash
pip install -r requirements.txt
python threatforge_server.py
```

### Step 2: Run Flutter App (Terminal 2)
```bash
flutter pub get
flutter run
```

That's it! The app will launch on your connected device or emulator.

---

## 📱 Device Options

### Android Emulator
```bash
flutter emulators --launch <emulator_id>
flutter run
```

### iOS Simulator (macOS only)
```bash
open -a Simulator
flutter run
```

### Physical Device
1. Connect via USB
2. Enable USB debugging (Android) or trust computer (iOS)
3. Run: `flutter run`

### Chrome (for quick testing)
```bash
flutter run -d chrome
```

---

## 🔧 Important: Backend URL Configuration

**For Android Emulator:**
Edit `lib/screens/status_screen.dart` line 32:
```dart
Uri.parse('ws://10.0.2.2:8000/ws/status')  // Use 10.0.2.2 instead of localhost
```

**For iOS Simulator:**
```dart
Uri.parse('ws://localhost:8000/ws/status')  // localhost works fine
```

**For Physical Device:**
```dart
Uri.parse('ws://192.168.1.XXX:8000/ws/status')  // Use your computer's IP
```

To find your IP:
- macOS/Linux: `ifconfig | grep inet`
- Windows: `ipconfig`

---

## ✅ Verify It's Working

1. Backend shows: `INFO: Uvicorn running on http://0.0.0.0:8000`
2. Flutter shows: `Flutter run key commands.`
3. App launches with ThreatForge logo
4. Enter a threat description and click "Deploy Defense System"
5. Watch real-time pipeline execution

---

## 🎯 Example Prompts to Try

- "Build a fast detection model for zero-day phishing attacks"
- "Create a defense system for ransomware targeting healthcare"
- "Deploy a model to detect SQL injection attacks in real-time"
- "Detect advanced persistent threats in network traffic"

---

## 🔧 Quick Fixes

**Backend won't start?**
```bash
lsof -ti:8000 | xargs kill -9
python threatforge_server.py
```

**Flutter dependencies error?**
```bash
flutter clean
flutter pub get
```

**WebSocket connection failed?**
- Check backend is running
- Verify correct IP address for your device type
- Check firewall settings

**No devices found?**
```bash
flutter devices
```

---

## 📦 What You'll See

1. **Request Screen** - Dark-themed input with gradient effects
2. **Status Dashboard** - Real-time timeline + scrolling logs
3. **Final Report** - Metrics cards with deployment details

---

## 🎓 Pro Tips

- Use `r` for hot reload during development
- Use `R` for hot restart
- Press `q` to quit
- Use `flutter doctor` to check setup
- Keep both terminals visible to monitor logs

---

**Need detailed help?** See `FLUTTER_README.md`  
**Having issues?** Check `README.md`  

**Ready? Run `flutter run` now! 🚀**
