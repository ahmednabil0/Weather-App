# 🌦️ Weather App

A production-ready Flutter Weather Application built with **Clean Architecture**, **BLoC (Cubit)**, and enterprise-level software engineering practices.

This project was developed as part of the Flutter Developer technical assessment for **Tocaan**. While the original task required a simple weather application, the implementation goes beyond the requirements by focusing on scalability, maintainability, clean code, offline support, and modern Flutter architecture.

---

# ✨ Features

- 🔍 Search weather by city name
- 🌡️ Display current temperature
- ☁️ Display weather condition
- 🏙️ Display city information
- 🌤️ Dynamic weather icon
- ⏳ Loading state while fetching data
- ❌ User-friendly error handling
- 📡 Network connectivity detection
- 💾 Offline cache support
- 📱 Fully responsive UI
- 🎨 Material 3 Design

---

# 🏗️ Architecture

The application follows **Feature-First Clean Architecture** with strict separation of responsibilities.

```
Presentation
     │
     ▼
   Cubit
     │
     ▼
 Use Cases
     │
     ▼
 Repository
     │
 ┌───┴──────────┐
 ▼              ▼
Remote      Local Cache
Datasource   Datasource
```

### Layers

### Presentation

- Flutter Widgets
- Cubit (flutter_bloc)
- UI State Management

### Domain

- Business Logic
- Entities
- Repository Contracts
- Use Cases

### Data

- API Integration
- Local Cache
- DTOs
- Repository Implementation
- Mappers

---

# 📂 Project Structure

```
lib/

├── app/
├── core/
├── features/
│
└── weather/
    ├── data/
    ├── domain/
    └── presentation/
```

Each layer has a single responsibility, making the project highly scalable and easy to maintain.

---

# 🧰 Tech Stack

### State Management

- flutter_bloc (Cubit)

### Architecture

- Clean Architecture
- Repository Pattern
- Feature First Structure

### Networking

- Dio
- Interceptors

### Functional Programming

- Dartz

### Dependency Injection

- GetIt

### Local Storage

- SharedPreferences

### Connectivity

- Connectivity Plus
- Internet Connection Checker

### Routing

- GoRouter

### Logging

- Logger

---

# ⚙️ Engineering Decisions

This project was intentionally implemented using production-level architecture rather than a basic assignment structure.

### ✔ Clean Architecture

Clear separation between UI, business logic, and data sources.

### ✔ Repository Pattern

The repository determines whether data comes from the remote API or the local cache.

### ✔ Offline Support

The latest successful weather response is cached locally and displayed when the device is offline.

### ✔ Functional Error Handling

Errors are mapped into domain failures and handled gracefully in the presentation layer.

### ✔ Dependency Injection

All dependencies are registered through GetIt for loose coupling and testability.

### ✔ Scalable Feature Structure

Each feature is self-contained, making future expansion straightforward.

---

# 📡 API

Weather data is retrieved from **WeatherAPI**.

The application searches using the city entered by the user and displays the latest weather information.

---

# ✅ Assignment Requirements

| Requirement | Status |
|------------|--------|
| Search by city | ✅ |
| Weather API Integration | ✅ |
| Display city name | ✅ |
| Display temperature | ✅ |
| Display weather description | ✅ |
| Display weather icon | ✅ |
| Loading indicator | ✅ |
| Bloc State Management | ✅ |
| Error Handling | ✅ |
| Responsive Design | ✅ |
| Offline Cache | ✅ |
| Modular & Clean Code | ✅ |

---

# 📱 Screenshots

## Home

(Add Screenshot)

---

## Search Result

(Add Screenshot)

---

## Loading

(Add Screenshot)

---

## Error State

(Add Screenshot)

---

## Offline Cached Data

(Add Screenshot)

---

# 🚀 Getting Started

## Clone the repository

```bash
git clone https://github.com/ahmednabil0/Weather-App.git
```

## Install dependencies

```bash
flutter pub get
```

## Run the application

```bash
flutter run
```

---

# 🏛️ Architecture Highlights

- Feature-First Clean Architecture
- Repository Pattern
- Cubit State Management
- Dependency Injection
- Offline-First Ready
- Functional Error Handling
- Scalable Folder Structure
- Responsive UI
- SOLID Principles
- DRY Code
- Enterprise-Level Code Organization

---

# 👨‍💻 Author

Ahmed Nabil

Flutter Developer

- GitHub: https://github.com/ahmednabil0
- LinkedIn: https://www.linkedin.com/in/ahmednabil67

---

> This project demonstrates not only the required functionality but also how a simple application can be engineered using enterprise-level Flutter architecture and modern software development best practices.
<img width="1080" height="2400" alt="Screenshot_1784821783" src="https://github.com/user-attachments/assets/29b819f8-4b96-4855-97df-72fbd1fdf84c" />
<img width="1080" height="2400" alt="Screenshot_1784820889" src="https://github.com/user-attachments/assets/1c966c86-f73c-491c-969a-e9ed6291df0e" />
<img width="1080" height="2400" alt="Screenshot_1784820372" src="https://github.com/user-attachments/assets/c3024893-1e45-45c3-a54a-42c23fde3b32" />
<img width="1080" height="2400" alt="Screenshot_1784820368" src="https://github.com/user-attachments/assets/1fdc5af6-abf4-44ca-a4c1-a1c0cc917f61" />
