# ✅ ThreatForge Setup Checklist

Complete this checklist to ensure everything is ready to run.

## 📋 Prerequisites Check

### Python Environment
- [ ] Python 3.8+ installed (`python --version`)
- [ ] pip installed (`pip --version`)
- [ ] Virtual environment activated (optional but recommended)

### Flutter Environment
- [ ] Flutter SDK 3.0.0+ installed (`flutter --version`)
- [ ] Dart SDK 3.0.0+ installed (comes with Flutter)
- [ ] Flutter doctor shows no critical issues (`flutter doctor`)

### Device/Emulator
- [ ] Android emulator configured OR
- [ ] iOS simulator available (macOS only) OR
- [ ] Physical device connected with USB debugging enabled

## 🔧 Backend Setup

### Step 1: Install Dependencies
```bash
pip install -r requirements.txt
```
- [ ] FastAPI installed
- [ ] Uvicorn installed
- [ ] WebSockets installed
- [ ] No installation errors

### Step 2: Test Backend
```bash
python threatforge_server.py
```
- [ ] Server starts without errors
- [ ] Shows: `Uvicorn running on http://0.0.0.0:8000`
- [ ] Can access http://localhost:8000 in browser
- [ ] Shows JSON response with service info

### Step 3: Test WebSocket (Optional)
```bash
python test_backend.py
```
- [ ] Connects successfully
- [ ] Receives STATUS messages
- [ ] Receives LOG messages
- [ ] No connection errors

## 📱 Flutter App Setup

### Step 1: Install Dependencies
```bash
flutter pub get
```
- [ ] All packages downloaded successfully
- [ ] No dependency conflicts
- [ ] web_socket_channel package installed

### Step 2: Check Devices
```bash
flutter devices
```
- [ ] At least one device/emulator listed
- [ ] Device shows as connected

### Step 3: Configure Backend URL

Edit `lib/screens/status_screen.dart` line 32:

**For Android Emulator:**
```dart
Uri.parse('ws://10.0.2.2:8000/ws/status')
```
- [ ] Changed localhost to 10.0.2.2

**For iOS Simulator:**
```dart
Uri.parse('ws://localhost:8000/ws/status')
```
- [ ] Using localhost (default)

**For Physical Device:**
```dart
Uri.parse('ws://YOUR_IP:8000/ws/status')
```
- [ ] Found computer's IP address
- [ ] Updated URL with correct IP
- [ ] Both devices on same network

### Step 4: Run the App
```bash
flutter run
```
- [ ] App builds successfully
- [ ] No compilation errors
- [ ] App launches on device/emulator
- [ ] Shows ThreatForge logo and input screen

## 🧪 Integration Test

### Test the Complete Flow
1. [ ] Backend is running (Terminal 1)
2. [ ] Flutter app is running (Terminal 2)
3. [ ] App shows request screen
4. [ ] Enter test prompt: "Detect phishing attacks"
5. [ ] Click "Deploy Defense System"
6. [ ] Status screen appears
7. [ ] Timeline shows agent stages
8. [ ] Logs scroll automatically
9. [ ] All 4 stages complete
10. [ ] Report screen appears
11. [ ] Metrics display correctly
12. [ ] Can return to request screen

## 🔍 Troubleshooting

### Backend Issues
- [ ] Port 8000 not in use (`lsof -ti:8000`)
- [ ] Firewall allows connections
- [ ] Python dependencies installed correctly

### Flutter Issues
- [ ] Flutter doctor shows no errors
- [ ] Correct device selected
- [ ] WebSocket URL configured correctly
- [ ] Network connectivity working

### Connection Issues
- [ ] Backend running before starting app
- [ ] Correct IP address for device type
- [ ] No firewall blocking connections
- [ ] Both on same network (for physical devices)

## 📊 Performance Check

- [ ] Backend starts in < 2 seconds
- [ ] App launches in < 3 seconds
- [ ] WebSocket connects immediately
- [ ] Logs update in real-time
- [ ] UI animations are smooth (60 FPS)
- [ ] No lag or stuttering

## 🎯 Final Verification

- [ ] Can deploy multiple defenses in a row
- [ ] Back button works correctly
- [ ] App handles connection errors gracefully
- [ ] Logs are readable and informative
- [ ] Metrics display correctly
- [ ] UI looks professional and polished

## 📱 Platform-Specific Checks

### Android
- [ ] Minimum SDK 21 (Android 5.0)
- [ ] Internet permission in AndroidManifest.xml
- [ ] App icon displays correctly
- [ ] No Android-specific errors

### iOS
- [ ] Minimum iOS 11.0
- [ ] Info.plist configured correctly
- [ ] App runs on simulator
- [ ] No iOS-specific errors

## 🎉 Ready for Demo!

If all items are checked, you're ready to demonstrate ThreatForge!

### Demo Script
1. Show the request screen
2. Explain the problem (manual MLOps takes weeks)
3. Enter a threat description
4. Show real-time pipeline execution
5. Highlight the 4 autonomous agents
6. Show the live logs
7. Display final metrics
8. Emphasize: "Minutes, not weeks!"

---

**All checked? You're ready to deploy autonomous defenses! 🚀**
