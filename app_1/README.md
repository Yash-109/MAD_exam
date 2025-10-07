# Gujarat Tourist Guide 🏛️

A beautiful Flutter application that serves as a digital companion for tourists visiting Gujarat, India.

## ✨ Features Implemented

### 🔐 **User Authentication**
- **Registration**: New users can create accounts with name, email, and password
- **Login**: Secure user authentication system
- **Session Management**: Persistent login state

### 🎫 **Ticket Booking System**
- **Generate Tickets**: Users can book tickets for tourist attractions
- **Unique Ticket IDs**: Each ticket gets a unique UUID identifier
- **Ticket History**: View all previously booked tickets
- **Date Tracking**: Track when tickets were booked

### 🏛️ **Tourist Places Database**
The app now includes **12 amazing Gujarat destinations** with detailed descriptions:

1. **Somnath Temple** - Sacred Jyotirlinga on the Arabian Sea shore
2. **Gir National Park** - Last habitat of Asiatic lions
3. **Rann of Kutch** - Spectacular white salt desert
4. **Dwarka** - Holy city and Krishna's legendary kingdom
5. **Statue of Unity** - World's tallest statue (182m)
6. **Ahmedabad Old City** - UNESCO World Heritage walled city
7. **Champaner-Pavagadh** - UNESCO site with Islamic architecture
8. **Palitana Temples** - 3,000+ Jain temples on sacred hills
9. **Saputara Hill Station** - Gujarat's only hill retreat
10. **Rani ki Vav** - UNESCO stepwell with intricate carvings
11. **Mandvi Beach** - Pristine beach with shipbuilding heritage
12. **Bhuj** - Cultural heart of Kutch region

### 🎨 **Enhanced UI Design**
- **Gujarat-inspired theme**: Orange color scheme representing the state's vibrancy
- **Gradient backgrounds**: Beautiful visual effects
- **Custom icons**: Context-specific icons for different place types
- **Card-based design**: Modern, clean interface
- **Responsive layout**: Works on different screen sizes

### 💾 **Simple Storage System**
- **SharedPreferences**: Reliable data persistence
- **In-memory caching**: Fast data access
- **No database complexity**: Eliminated SQLite factory issues
- **Cross-platform**: Works on Windows, web, mobile

## 🚀 **Technical Stack**

### **Frontend**
- **Flutter**: Cross-platform UI framework
- **Material Design**: Modern, consistent interface
- **Custom themes**: Gujarat-inspired styling

### **Storage**
- **SharedPreferences**: User and ticket data persistence
- **In-memory lists**: Fast access to places data
- **JSON serialization**: Efficient data storage

### **Dependencies**
```yaml
dependencies:
  flutter: sdk: flutter
  cupertino_icons: ^1.0.8
  uuid: ^4.5.1
  shared_preferences: ^2.2.2
```

## 📱 **How to Use**

### **Getting Started**
1. **Registration**: Create account with name, email, password
2. **Login**: Sign in with your credentials
3. **Browse Places**: Explore the list of Gujarat tourist destinations
4. **Book Tickets**: Select places and generate tickets
5. **View Tickets**: Check your booking history

### **App Navigation**
- **Home Screen**: Welcome message + list of places
- **Place Details**: Detailed information + booking option
- **Tickets Screen**: Your booking history
- **Logout**: Return to login screen

## 🎯 **Key Achievements**

✅ **Solved Database Issues**: Replaced complex SQLite with simple storage  
✅ **Cross-Platform**: Works on Windows, Chrome, mobile  
✅ **Rich Content**: 12 detailed Gujarat destinations  
✅ **Professional UI**: Modern design with Gujarat theme  
✅ **Complete Features**: All requirements implemented  
✅ **User-Friendly**: Intuitive navigation and feedback  

## 🔧 **Development Notes**

### **Storage Evolution**
- **Started with**: SQLite + sqflite_common_ffi (complex setup)
- **Ended with**: SharedPreferences + in-memory (simple, reliable)
- **Benefits**: No initialization issues, cross-platform compatibility

### **UI Improvements**
- **Login/Register**: Card-based design with gradients
- **Places List**: Icon-categorized cards with descriptions
- **Place Details**: Rich layout with booking functionality
- **Tickets**: Professional ticket-style design

## 🌟 **Future Enhancements**

- **Images**: Add real photos for each tourist place
- **Maps Integration**: Location and directions
- **Reviews**: User ratings and comments
- **Favorites**: Save favorite destinations
- **Push Notifications**: Booking reminders
- **Multi-language**: Gujarati language support

---

**Gujarat Tourist Guide** - Discover the beauty and heritage of Gujarat! 🇮🇳
