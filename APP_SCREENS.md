# 📱 ThreatForge Flutter App - Screen Guide

## Visual Overview of the Mobile App

### 🎨 Design Theme
- **Color Palette**: Dark cybersecurity theme
  - Primary: Cyan (#00D9FF)
  - Secondary: Blue (#3B82F6)
  - Success: Green (#10B981)
  - Background: Dark navy gradients (#0A0E27, #1E293B, #0F172A)
- **Typography**: Clean, modern, hierarchical
- **Animations**: Smooth transitions, gradient effects, loading states

---

## Screen 1: Request Screen (Input)

```
┌─────────────────────────────────────┐
│                                     │
│         [Security Icon]             │
│                                     │
│      🛡️ ThreatForge                 │
│   Autonomous ML Defense Agent      │
│  Deploy threat detection models    │
│     in minutes, not weeks          │
│                                     │
│  ┌───────────────────────────────┐ │
│  │ What threat do you need a     │ │
│  │ defense for?                  │ │
│  │                               │ │
│  │ ┌───────────────────────────┐ │ │
│  │ │ e.g., Build a fast        │ │ │
│  │ │ detection model for the   │ │ │
│  │ │ latest zero-day phishing  │ │ │
│  │ │ attack targeting login    │ │ │
│  │ │ pages                     │ │ │
│  │ └───────────────────────────┘ │ │
│  └───────────────────────────────┘ │
│                                     │
│  ┌───────────────────────────────┐ │
│  │  🚀 Deploy Defense System     │ │
│  └───────────────────────────────┘ │
│                                     │
└─────────────────────────────────────┘
```

**Features:**
- Gradient background (dark navy)
- Circular icon with gradient glow
- Large gradient title text
- Rounded input card with border glow
- Multi-line text input
- Large action button with shadow
- Responsive to keyboard

---

## Screen 2: Status Dashboard (Real-time)

```
┌─────────────────────────────────────┐
│ ← 🛡️ ThreatForge - Live Pipeline   │
│   Autonomous agents are building... │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │ 📊 Pipeline Timeline            │ │
│ │                                 │ │
│ │ ✅ TI Agent: Data Discovery     │ │
│ │    ✅ Complete                  │ │
│ │    23:51                        │ │
│ │                                 │ │
│ │ 🔄 ML Engineer: Training        │ │
│ │    Processing...                │ │
│ │    23:53                        │ │
│ │                                 │ │
│ │ ⏳ ML Engineer: Evaluation      │ │
│ │    Waiting...                   │ │
│ │                                 │ │
│ │ ⏳ MLOps: Deployment            │ │
│ │    Waiting...                   │ │
│ └─────────────────────────────────┘ │
│                                     │
│ ┌─────────────────────────────────┐ │
│ │ 📝 Live Agent Logs              │ │
│ │ ┌─────────────────────────────┐ │ │
│ │ │ [14:23:45] 🔍 Initializing  │ │ │
│ │ │ [14:23:46] 📋 Analyzing...  │ │ │
│ │ │ [14:23:47] 🌐 Searching...  │ │ │
│ │ │ [14:23:48] 📊 Found 15,247  │ │ │
│ │ │ [14:23:49] 🧹 Cleaning...   │ │ │
│ │ │ [14:23:50] ⚖️ Balancing...   │ │ │
│ │ │ [14:23:51] 🔧 Extracting... │ │ │
│ │ │ [14:23:52] ✅ Complete!     │ │ │
│ │ └─────────────────────────────┘ │ │
│ └─────────────────────────────────┘ │
└─────────────────────────────────────┘
```

**Features:**
- Back button navigation
- Two-column layout (timeline + logs)
- Real-time status updates
- Animated spinner for in-progress stages
- Check marks for completed stages
- Timestamps for each stage
- Scrolling log feed with auto-scroll
- Console-style monospace logs
- Green text for logs (terminal style)
- Gradient borders on cards

---

## Screen 3: Final Report (Output)

```
┌─────────────────────────────────────┐
│                                     │
│   ┌─────────────────────────────┐  │
│   │ ✅ Deployment Complete      │  │
│   └─────────────────────────────┘  │
│                                     │
│      Defense System Active         │
│  Your threat detection model is    │
│  now deployed and operational      │
│                                     │
│  ┌───────────────────────────────┐ │
│  │         🎯                    │ │
│  │        98.4%                  │ │
│  │       Accuracy                │ │
│  └───────────────────────────────┘ │
│                                     │
│  ┌───────────────────────────────┐ │
│  │         📈                    │ │
│  │        0.97                   │ │
│  │      F1-Score                 │ │
│  └───────────────────────────────┘ │
│                                     │
│  ┌───────────────────────────────┐ │
│  │         ⚡                    │ │
│  │       1.8 MB                  │ │
│  │     Model Size                │ │
│  └───────────────────────────────┘ │
│                                     │
│  ┌───────────────────────────────┐ │
│  │ 🚀 Deployment Details         │ │
│  │                               │ │
│  │ Status: ✅ Live & Operational │ │
│  │ API Endpoint:                 │ │
│  │ https://api.threatforge.io... │ │
│  │ Deployment Time: 3m 42s       │ │
│  └───────────────────────────────┘ │
│                                     │
│  ┌───────────────────────────────┐ │
│  │  🔄 Deploy Another Defense    │ │
│  └───────────────────────────────┘ │
│                                     │
└─────────────────────────────────────┘
```

**Features:**
- Success badge at top
- Large gradient title
- Three metric cards with icons
- Large, bold metric values
- Deployment details card
- Green border for success state
- Action button to restart
- Scrollable content
- Professional spacing

---

## 🎬 User Flow

```
Request Screen
     │
     │ User enters threat description
     │ Clicks "Deploy Defense System"
     ▼
Status Dashboard
     │
     │ WebSocket connects to backend
     │ Timeline updates in real-time
     │ Logs scroll automatically
     │ 4 stages complete (~3-4 min)
     ▼
Final Report
     │
     │ Shows metrics and deployment
     │ User can deploy another defense
     │ Returns to Request Screen
     ▼
Request Screen
```

---

## 🎨 UI Components Used

### Material Design Widgets
- `Scaffold` - Screen structure
- `Container` - Layout and styling
- `Card` - Elevated surfaces
- `TextField` - Text input
- `ElevatedButton` - Action buttons
- `ListView` - Scrollable lists
- `CircularProgressIndicator` - Loading states
- `Icon` - Visual indicators
- `Text` - Typography
- `Row` / `Column` - Layout
- `Padding` - Spacing
- `SafeArea` - Device-safe regions

### Custom Styling
- `BoxDecoration` - Gradients, borders, shadows
- `BorderRadius` - Rounded corners
- `LinearGradient` - Color transitions
- `ShaderMask` - Gradient text
- `BoxShadow` - Depth and elevation

---

## 📐 Layout Specifications

### Spacing
- Screen padding: 24px
- Card padding: 20-24px
- Element spacing: 12-16px
- Section spacing: 32-40px

### Typography
- Display Large: 48px, Bold
- Display Medium: 36px, Bold
- Title: 24px, Bold
- Subtitle: 20px, Semi-bold
- Body: 16px, Regular
- Caption: 14px, Regular
- Small: 12px, Regular

### Colors
- Primary: #00D9FF (Cyan)
- Secondary: #3B82F6 (Blue)
- Success: #10B981 (Green)
- Error: #EF4444 (Red)
- Background: #0A0E27 (Dark Navy)
- Surface: #1E293B (Slate)
- Text Primary: #FFFFFF (White)
- Text Secondary: #FFFFFF60 (White 60%)

### Border Radius
- Cards: 20px
- Buttons: 16px
- Input fields: 12px
- Badges: 50px (pill shape)

---

## 🎯 Responsive Design

- Works on phones (small screens)
- Works on tablets (large screens)
- Portrait and landscape orientations
- Adapts to different screen sizes
- Safe area handling for notches
- Keyboard-aware scrolling

---

## ⚡ Performance

- 60 FPS animations
- Smooth scrolling
- Instant UI updates
- Efficient WebSocket handling
- Minimal memory usage
- Fast startup time

---

**This design provides a professional, modern, and intuitive mobile experience for deploying autonomous ML defense systems!**
