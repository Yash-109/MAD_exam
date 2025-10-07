# Gujarat Tourist Guide App

A Flutter mobile application for exploring Gujarat's amazing tourist destinations. This app features user authentication, place discovery, and ticket booking functionality.

## 📱 Features

- **User Authentication**: Registration and login system
- **Tourist Places**: Browse 12 amazing Gujarat destinations
- **Ticket Booking**: Book tickets for places with different types (Regular, Premium, VIP)
- **My Tickets**: View and manage booked tickets
- **Detailed Information**: Rich descriptions and highlights for each place
- **Beautiful UI**: Gujarat-inspired orange theme with gradient backgrounds

## 🏗️ Project Structure

The project has been organized into a clean, maintainable file structure:

```
lib/
├── main.dart                    # App entry point and theme configuration
├── models/                      # Data models
│   ├── user.dart               # User model
│   ├── place.dart              # Place model
│   └── ticket.dart             # Ticket model
├── services/                    # Business logic and data services
│   └── database_service.dart   # Database operations using SharedPreferences
└── screens/                     # UI screens
    ├── auth_screen.dart        # Authentication (login/register)
    ├── home_screen.dart        # Home screen with places list
    ├── place_detail_screen.dart # Place details and booking
    └── tickets_screen.dart     # User tickets management
```

## 🎨 Design Features

### Color Scheme
- Primary Color: Orange (#FF6B35) - representing Gujarat's vibrant culture
- Gradient backgrounds for visual appeal
- Material Design 3 components

### UI Components
- **Card-based Design**: Modern card layouts for places and tickets
- **Gradient Backgrounds**: Beautiful orange gradients
- **Custom Icons**: Context-aware icons for different place types
- **Ticket Design**: Realistic ticket cards with dotted separators

## 📍 Featured Places

The app showcases 12 incredible Gujarat destinations:

1. **Somnath Temple** - Ancient Jyotirlinga shrine
2. **Gir National Park** - Home to Asiatic Lions
3. **Statue of Unity** - World's tallest statue
4. **Dwarka** - Sacred Char Dham pilgrimage site
5. **Rann of Kutch** - Spectacular salt desert
6. **Sabarmati Ashram** - Gandhi's historic residence
7. **Akshardham Temple** - Architectural marvel
8. **Mandvi Beach** - Pristine coastal beauty
9. **Champaner-Pavagadh** - UNESCO World Heritage Site
10. **Palitana Temples** - Largest Jain temple complex
11. **Saputara Hill Station** - Gujarat's only hill station
12. **Rani ki Vav** - Intricate stepwell architecture

## 🔧 Technical Implementation

### Architecture
- **Separation of Concerns**: Models, Services, and UI are clearly separated
- **State Management**: StatefulWidget with setState for simple state management
- **Data Persistence**: SharedPreferences for user data and tickets
- **Navigation**: Material PageRoute for screen transitions

### Data Storage
- **User Data**: Stored in SharedPreferences with JSON serialization
- **Places Data**: Hardcoded comprehensive place information
- **Tickets**: Generated with timestamps and stored persistently

### Key Components

#### Models
- **User**: Contains id, name, email, password
- **Place**: Rich place information with highlights and descriptions
- **Ticket**: Booking information with unique IDs

#### Services
- **DatabaseService**: Singleton pattern for data operations
- **Authentication**: Login/register with email validation
- **Ticket Management**: Create and retrieve user tickets

#### Screens
- **AuthGate**: Determines if user is logged in
- **LoginRegisterScreen**: Authentication interface
- **HomeScreen**: Main navigation with bottom tabs
- **PlacesListScreen**: Grid/list of tourist places
- **PlaceDetailScreen**: Detailed place information and booking
- **TicketsScreen**: User's booked tickets

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (latest stable version)
- Chrome browser (for web testing)
- Android Studio or VS Code with Flutter extension

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd app_1
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   # For web (Chrome)
   flutter run -d chrome
   
   # For Android
   flutter run -d android
   
   # For Windows
   flutter run -d windows
   ```

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  uuid: ^4.5.1
  shared_preferences: ^2.2.2
```

## 🎯 Usage

### User Registration/Login
1. Launch the app
2. Choose "Register" for new users or "Login" for existing users
3. Fill in the required information
4. Successfully authenticate to access the main app

### Exploring Places
1. Browse the list of Gujarat tourist destinations
2. Tap on any place to view detailed information
3. Read about the place's history, highlights, and significance

### Booking Tickets
1. On the place detail screen, select a ticket type
2. Tap "Book Ticket" to reserve your visit
3. View confirmation with ticket ID and details

### Managing Tickets
1. Navigate to "My Tickets" tab
2. View all your booked tickets
3. Each ticket shows place name, booking date, and ticket ID

## 🔮 Future Enhancements

- **Location Services**: GPS integration for nearby places
- **Photo Gallery**: Image galleries for each destination
- **Reviews System**: User reviews and ratings
- **Social Features**: Share favorite places
- **Offline Support**: Download place information for offline viewing
- **Push Notifications**: Booking reminders and updates
- **Payment Integration**: Real ticket purchasing
- **Advanced Search**: Filter places by type, location, etc.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Gujarat Tourism for inspiration
- Material Design for UI guidelines
- SharedPreferences package for simple data persistence

---

**Happy Exploring Gujarat! 🌟**