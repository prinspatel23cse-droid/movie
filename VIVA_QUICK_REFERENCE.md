# CineBook - Viva Quick Reference Guide

## 🎯 Quick Project Overview (30 seconds)
**CineBook** is a cross-platform movie ticket booking app built with Flutter. Users can browse movies from TMDB API, select seats interactively, and book tickets with Firebase backend integration.

---

## 📋 Key Points to Mention

### 1. Technology Stack (When asked: "What technologies did you use?")
- **Frontend**: Flutter (Dart language)
- **State Management**: GetX (for reactive programming)
- **Backend**: Firebase (Authentication + Firestore database)
- **External API**: TMDB (The Movie Database) for real-time movie data
- **Architecture**: MVC pattern with GetX

### 2. Main Features (When asked: "What are the features?")
1. ✅ User Authentication (Login/Register)
2. ✅ Browse Movies (Now Showing & Coming Soon)
3. ✅ Real-time Search (filter by title/genre)
4. ✅ Movie Details & Showtime Selection
5. ✅ Interactive Seat Selection (80 seats, 8×10 grid)
6. ✅ Booking Summary & Payment
7. ✅ Booking History (saved in Firestore)
8. ✅ User Profile Management

### 3. Architecture (When asked: "Explain the architecture")
- **Modular Structure**: Each feature in separate module
- **GetX Pattern**: Controllers (logic) + Views (UI) + Bindings (dependency injection)
- **Service Layer**: Separate services for Firebase and TMDB API
- **Reactive State**: Observables update UI automatically

### 4. Data Flow (When asked: "How does booking work?")
```
Home → Select Movie → Choose Date/Time → Select Seats → 
Review Summary → Payment → Save to Firestore → Booking History
```

### 5. Key Modules Explanation

#### Authentication Module
- Uses Firebase Authentication
- Stores user profile in Firestore
- Email/password authentication

#### Home Module
- Fetches movies from TMDB API
- Real-time search functionality
- Shows user's city from profile

#### Seat Selection Module
- Interactive 8×10 grid (80 seats)
- Visual states: Available, Selected, Booked
- Real-time price calculation (₹250/seat)
- Prevents booking already booked seats

#### Payment Module
- Saves booking to Firestore
- Links booking to user ID
- Updates booking history

---

## 🔍 Technical Questions & Answers

### Q: How does state management work?
**A**: Using GetX with reactive observables (`.obs`). When data changes, UI automatically updates using `Obx()` widgets. Controllers hold business logic, views display UI.

### Q: How do you fetch movie data?
**A**: Using TMDB API through `TmdbService`. Two endpoints: `/movie/now_playing` and `/movie/upcoming`. If API fails, app falls back to mock data for reliability.

### Q: How is data stored?
**A**: Firebase Firestore. Two collections:
- `users`: User profiles (email, name, city, etc.)
- `bookings`: All bookings linked to user ID

### Q: How does search work?
**A**: Real-time filtering. As user types, `searchQuery` observable updates, triggering filtered lists. Searches both movie titles and genres (case-insensitive).

### Q: How does seat selection work?
**A**: Each seat has unique ID (row letter + column number, e.g., A1, B5). State stored in observable set. Toggle selection updates state, UI reflects changes instantly. Price calculated dynamically.

### Q: What happens if API fails?
**A**: App gracefully handles errors:
- Shows mock data as fallback
- Displays error message
- Provides retry option
- Ensures app remains functional

### Q: How is user data secured?
**A**: 
- Firebase Authentication secures login
- Bookings filtered by user ID (users only see their bookings)
- Firestore security rules (can mention if implemented)

### Q: What's the project structure?
**A**: Modular architecture:
- `modules/`: Feature-specific code (auth, home, booking, etc.)
- `services/`: Firebase and API services
- `widgets/`: Reusable UI components
- `routes/`: Navigation configuration
- `data/`: Models and mock data

---

## 💡 Points to Emphasize

1. **Real-world Integration**: TMDB API for actual movie data
2. **Complete Workflow**: End-to-end booking process
3. **Error Handling**: Graceful degradation with fallbacks
4. **User Experience**: Smooth animations, modern UI design
5. **Scalability**: Modular structure allows easy feature addition
6. **Reactive Programming**: GetX makes state management simple
7. **Cross-platform**: Single codebase for Android, iOS, Web

---

## 🎨 UI/UX Highlights

- **Dark Theme**: Modern dark UI with amber accents
- **Custom Widgets**: Reusable components (MovieCard, SeatWidget)
- **Animations**: Smooth transitions and interactions
- **Responsive**: Works on different screen sizes
- **Visual Feedback**: Clear states for seats, buttons, etc.

---

## 📊 Project Statistics (Optional)

- **Total Modules**: 9 main modules
- **Screens**: 11 routes
- **Services**: 2 (Firebase, TMDB)
- **Custom Widgets**: 4 reusable widgets
- **Seats**: 80 seats per show (8 rows × 10 columns)

---

## 🔧 Challenges Solved (If asked)

1. **API Integration**: Handling TMDB API responses and error cases
2. **State Management**: Keeping UI in sync with booking selections
3. **Data Persistence**: Storing bookings in Firestore correctly
4. **Search Implementation**: Real-time filtering with reactive variables
5. **Seat Selection Logic**: Managing seat states and preventing conflicts

---

## 📝 Code Examples to Explain

### 1. Reactive State Management
```dart
final selectedSeats = <String>{}.obs;  // Observable
Obx(() => Text('${selectedSeats.length} seats'))  // Auto-updates
```

### 2. API Integration
```dart
final response = await http.get(uri);
final movies = response.map((data) => Movie.fromJson(data));
```

### 3. Firestore Save
```dart
await firestore.collection('bookings').add({
  'userId': user.uid,
  'title': movie.title,
  'seats': selectedSeats,
  // ...
});
```

---

## ✅ Testing Points (If asked)

- Can mention unit tests for controllers
- Widget tests for UI components
- Integration tests for booking flow
- API mocking for service tests

---

## 🚀 Deployment (If asked)

- Firebase project configured
- Ready for Android/iOS/Web builds
- Environment variables set
- Build configurations ready

---

## 🎯 Final Summary Statement

"This project demonstrates a complete, production-ready movie booking application with real API integration, Firebase backend, interactive UI components, and a smooth user experience. It showcases modern Flutter development practices with clean architecture and reactive state management."

---

## 📌 Quick Tips for Viva

1. **Start with overview**: "It's a movie booking app with..."
2. **Be specific**: Mention actual numbers (80 seats, 8 modules, etc.)
3. **Show understanding**: Explain WHY you chose GetX, Firebase, etc.
4. **Be honest**: If something isn't implemented, admit it and explain how you'd do it
5. **Code walkthrough**: Be ready to explain any part of the code
6. **Demo ready**: Have the app running to show functionality

---

**Good Luck with your Viva! 🎉**

