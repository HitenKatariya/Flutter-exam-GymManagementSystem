# 🏋️‍♀️ Gym Management System

A comprehensive **Flutter application** for managing gym operations with complete CRUD functionality, cross-platform support, and intuitive UI design.

## 📱 Features

### 🔥 Core Functionalities

#### **Member Management**
- ✅ Complete member records with personal information
- ✅ Contact details (phone, email)
- ✅ Membership plans (Monthly/Yearly)
- ✅ Real-time attendance tracking
- ✅ Member search and filtering

#### **Fees Management**
- ✅ Payment status tracking (Paid/Due)
- ✅ Due date management
- ✅ Payment history logging
- ✅ Toggle payment status
- ✅ Financial overview

#### **Member Registration**
- ✅ Easy registration form with validation
- ✅ Automatic database insertion
- ✅ Real-time UI updates
- ✅ Form validation and error handling

#### **CRUD Operations**
- ✅ **Create**: Add new members
- ✅ **Read**: View member list and details
- ✅ **Update**: Edit member info, payments, attendance
- ✅ **Delete**: Remove members with confirmation

## 🚀 Technology Stack

- **Framework**: Flutter 3.x
- **Language**: Dart
- **Database**: 
  - SQLite (Mobile/Desktop)
  - In-memory storage (Web)
- **State Management**: setState
- **Architecture**: MVC Pattern

## 📱 Supported Platforms

- ✅ **Android** - Full SQLite persistence
- ✅ **iOS** - Full SQLite persistence  
- ✅ **Windows** - Full SQLite persistence
- ✅ **macOS** - Full SQLite persistence
- ✅ **Linux** - Full SQLite persistence
- ✅ **Web** - Session-based storage

## 🛠️ Installation & Setup

### Prerequisites
- Flutter SDK (3.0+)
- Dart SDK (2.18+)
- Android Studio / VS Code
- Git

### Clone Repository
```bash
git clone https://github.com/HitenKatariya/Flutter-exam-GymManagementSystem.git
cd Flutter-exam-GymManagementSystem
```

### Install Dependencies
```bash
flutter pub get
```

### Run Application
```bash
# Web Browser
flutter run -d chrome --web-renderer html

# Windows Desktop
flutter run -d windows

# Android Device/Emulator
flutter run -d android

# iOS Device/Simulator (macOS only)
flutter run -d ios
```

## 📁 Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── member.dart          # Member data model
├── db/
│   └── database_helper.dart # Database operations
└── screens/
    ├── home_page.dart       # Member list screen
    ├── add_member_page.dart # Registration form
    └── member_details_page.dart # Member details & actions
```

## 🎯 Key Features Demonstration

### **Member Registration Flow**
1. **Launch App** → View member list
2. **Tap + Button** → Open registration form
3. **Fill Details** → Name, Phone, Email, Plan
4. **Save Member** → Auto-validation & database insertion
5. **View Member** → Instant UI update

### **Member Management**
- **View Details**: Tap any member from the list
- **Update Payment**: Toggle between Paid/Due status
- **Track Attendance**: Mark gym visits
- **Edit Information**: Update member details
- **Delete Member**: Remove with confirmation

### **Data Persistence**
- **Mobile/Desktop**: SQLite database with full persistence
- **Web Browser**: Session-based storage (data preserved during session)

## 👨‍💻 Developer

**Hiten Katariya**
- GitHub: [@HitenKatariya](https://github.com/HitenKatariya)
- Repository: [Flutter-exam-GymManagementSystem](https://github.com/HitenKatariya/Flutter-exam-GymManagementSystem)

---

⭐ **If you find this project helpful, please give it a star!** ⭐
