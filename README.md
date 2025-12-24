# Karfi

**Karfi** is a cross-platform policy simulation app that helps people understand how taxes and government policies actually affect their money.

Instead of long PDFs and confusing notifications, Karfi shows **clear numbers, comparisons, and visual impact** which is personalised for different user profiles like students, salaried individuals, and senior citizens.

The goal is simple: make policy understandable.

---

## ✨ What Karfi Does

- Simulates **income tax** changes and shows before/after impact  
- Explains **GST on goods** with real price comparisons  
- Uses **user presets** (student, senior citizen, etc.) for relevance  
- Works **offline** using transparent, rule-based calculations  
- Runs on **Android and Web** from a single codebase  

This is built for FINHACK 2025 with a focus on clarity, trust, and usability.

---

## 🧱 Tech Stack

### Frontend (Mobile + Web)
- **Flutter**
- **Flutter Web** (built using `flutter build web`)
- **Dart**

### State Management
- **Provider**
  - Manages onboarding state
  - User profile presets
  - App-wide preferences

### Storage
- **Shared Preferences**
  - Local, offline user data
  - No backend dependency

### Data & Logic
- **Pure Dart simulation logic**
- **Local JSON assets** for tax slabs and presets
- Rule-based, explainable calculations

---

## 📱 Platforms
- Android (APK)
- Web (static build, deployable on any hosting platform)

---

## 🧠 Design Philosophy
Karfi is built to be **understandable before being impressive**.

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (stable)
- Android Studio or a physical Android device

### Run locally
```bash
flutter pub get
flutter run
