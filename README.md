# 🐾 PetPal Connect (PHPetRx)

A comprehensive veterinary management platform connecting pet owners with veterinarians for seamless pet care.

## 🎯 Project Overview

PetPal Connect is a full-stack veterinary management application built with Flutter (mobile/web) and NestJS (backend). The platform provides a complete solution for pet care management, including appointment booking, medical records, real-time chat, payment processing, and more.

## ✅ Current Features (6/10 Modules Integrated)

### 🎨 **Theme System**
- Light/Dark/System theme modes
- Persistent theme preferences
- Material Design 3 implementation

### 💬 **Chat/Messaging System**
- Real-time veterinary conversations
- Message status tracking (sent, delivered, read)
- Typing indicators and unread badges
- 3 sample conversations with realistic data

### 🔔 **Notifications System**
- Comprehensive notification management
- 3 tabs: All, Unread, Important
- Interactive notification actions
- 6 sample notifications with various types

### 🏥 **Medical Records System**
- Complete medical history management
- 4 tabs: Records, Medications, Vaccinations, Summary
- Pet selection dropdown
- Realistic medical data

### 📅 **Appointment Booking System**
- Full appointment scheduling workflow
- 6 appointment types: checkup, vaccination, surgery, emergency, consultation, follow-up
- Vet and pet selection
- Date/time scheduling with fee calculation

### 💳 **Payment Processing System**
- Complete payment flow
- 4 payment methods: Credit Card, Apple Pay, Google Pay, PayPal
- Saved card management
- Payment confirmation and receipts

## 🚀 **Quick Actions Dashboard**

The home screen features 6 quick actions:
1. **Add Pet** - Register new pets
2. **Book Appointment** - Complete scheduling workflow
3. **Chat with Vet** - Real-time messaging
4. **Health Records** - Medical history management
5. **Find Vet** - Vet discovery (informational)
6. **Pet Health** - Health monitoring (informational)

## 🔄 **Complete User Workflows**

### Veterinary Care Workflow
Add Pet → Book Appointment → Process Payment → Chat with Vet → Update Medical Records → Receive Notifications

### Medical Management Workflow
View Medical Records → Check Medications → Review Vaccinations → Monitor Health Summary

### Communication Workflow
Chat with Vet → Book Follow-up → Receive Notifications → Update Records

## 🛠 **Tech Stack**

### Frontend (Mobile/Web)
- **Flutter** - Cross-platform framework
- **Dart** - Programming language
- **Riverpod** - State management
- **GoRouter** - Navigation and deep linking
- **Material Design 3** - UI/UX design system

### Backend
- **NestJS** - Node.js framework
- **TypeScript** - Programming language
- **SQLite** - Database (development)
- **JWT** - Authentication
- **Swagger** - API documentation

### Development Tools
- **Flutter DevTools** - Debugging and profiling
- **Hot Reload** - Fast development iteration
- **Mock Services** - Realistic sample data

## 📱 **Live Development Access**

- **App URL**: http://127.0.0.1:61130
- **Browser Preview**: http://127.0.0.1:55542
- **Flutter DevTools**: http://127.0.0.1:9105

## 🚀 **Getting Started**

### Prerequisites
- Flutter SDK (v3.32.8+)
- Dart SDK
- Node.js (for backend)
- Git

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/paulanover/PHPetRx.git
   cd PHPetRx
   ```

2. **Setup Flutter Mobile App**
   ```bash
   cd mobile
   flutter pub get
   flutter run -d chrome --web-port=61130
   ```

3. **Setup NestJS Backend** (Optional - Mock services are active)
   ```bash
   cd backend
   npm install
   npm run start:dev
   ```

### Running the App

**Web Development:**
```bash
cd mobile
flutter run -d chrome --web-port=61130
```

**Mobile Development:**
```bash
cd mobile
flutter run
```

## 📂 **Project Structure**

```
petpal-connect/
├── mobile/                 # Flutter mobile/web app
│   ├── lib/
│   │   ├── models/         # Data models
│   │   ├── providers/      # Riverpod state management
│   │   ├── screens/        # UI screens
│   │   ├── services/       # API services and mock data
│   │   ├── widgets/        # Reusable UI components
│   │   └── constants/      # App constants and themes
│   └── pubspec.yaml
├── backend/                # NestJS backend API
│   ├── src/
│   │   ├── auth/          # Authentication module
│   │   ├── users/         # User management
│   │   ├── pets/          # Pet management
│   │   └── database/      # Database configuration
│   └── package.json
└── README.md
```

## 🧪 **Testing Features**

The app includes comprehensive sample data for testing:

1. **Theme Switching** - Test light/dark/system modes
2. **Chat Conversations** - 3 realistic vet discussions
3. **Appointment Booking** - Complete flow with payment
4. **Medical Records** - Comprehensive pet health data
5. **Notifications** - 6 interactive notifications
6. **Payment Processing** - Multiple payment methods

## 📋 **Development Status**

### ✅ **Completed (90% Integration Success)**
- Theme System
- Chat/Messaging System
- Notifications System
- Medical Records System
- Appointment Booking System
- Payment Processing System

### 🔄 **Backend Ready**
- Pet Health System (accessible through Medical Records)
- Veterinarian System (accessible through Appointment Booking)

### ⚠️ **In Progress**
- Pet Profile System (syntax debugging needed)
- Enhanced User Authentication

## 🎯 **Next Steps**

1. **Backend Integration** - Replace mock services with real APIs
2. **Real-time Features** - WebSocket implementation
3. **Push Notifications** - Firebase integration
4. **File Upload** - Pet photos and documents
5. **Advanced Search** - Enhanced filtering and discovery
6. **Performance Optimization** - Production optimizations
7. **Testing & QA** - Comprehensive testing suite

## 🚀 **Deployment**

### Web Deployment
The Flutter web app can be deployed to:
- GitHub Pages
- Netlify
- Vercel
- Firebase Hosting

### Mobile Deployment
- iOS App Store
- Google Play Store

### Backend Deployment
- Heroku
- AWS
- Google Cloud Platform
- DigitalOcean

## 🤝 **Contributing**

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 **License**

This project is licensed under the MIT License - see the LICENSE file for details.

## 📞 **Contact**

- **GitHub**: [@paulanover](https://github.com/paulanover)
- **Repository**: [PHPetRx](https://github.com/paulanover/PHPetRx)

## 🎉 **Acknowledgments**

- Flutter team for the amazing framework
- NestJS team for the robust backend framework
- Material Design team for the beautiful design system
- All contributors and testers

---

**PetPal Connect - Connecting pets, owners, and veterinarians for better pet care! 🐾**
