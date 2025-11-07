# 🍽️ YOODEE - Food Discount App for Students

**Ton repas, ton mood, ta vie d'étudiant.**

Yoodee is a Flutter mobile application designed to help students discover the best food deals around them. The app features student verification through ID card scanning and provides personalized food recommendations.

## ✨ Features

### 🎨 Welcome Screen
- Eye-catching landing page with app logo
- Tagline: "Découvre les meilleurs plats autour de toi."
- Smooth navigation to authentication

### 🔐 Authentication System
- **Login**: Email and password authentication
- **Sign Up**: Complete registration flow with:
  - Full name input
  - University selection (dropdown)
  - Email and password fields
  - Student ID card verification

### 📸 Student Verification
- **Camera Scanner**: Take photo of student ID card
- **Gallery Upload**: Upload existing photo from device
- **Automatic Verification**: 
  - Loading state with animation ("Vérification...")
  - Success state with confirmation ("Carte vérifiée !")
  - Smart button states (disabled during verification)

### 🎯 Smart UI/UX
- Toggle between Login and Sign Up modes
- Form validation with error messages
- Conditional rendering based on user state
- Responsive design with scrollable content
- Color-coded feedback (orange for loading, green for success)

## 🛠️ Tech Stack

- **Framework**: Flutter 3.9.2+
- **Language**: Dart
- **State Management**: StatefulWidget with setState
- **Image Handling**: image_picker ^1.0.7
- **Architecture**: Clean separation of concerns
  - `lib/main.dart` - App entry point
  - `lib/pages/` - Screen widgets
  - `lib/utils/` - Constants and utilities

## 📁 Project Structure

```
lib/
├── main.dart              # App entry point
├── pages/
│   ├── welcome_page.dart  # Landing screen
│   ├── login_page.dart    # Auth screen (login + signup)
│   └── home_page.dart     # Home screen (placeholder)
└── utils/
    └── constants.dart     # App colors and constants
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Android Studio / VS Code
- Android Emulator or iOS Simulator

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/yoodee1.git
   cd yoodee1
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Supported Platforms

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ Windows
- ✅ macOS
- ✅ Linux

## 🎨 Color Scheme

- **Primary**: `#FF6B35` (Orange)
- **Background**: White
- **Text**: Black
- **Success**: Green
- **Error**: Red



