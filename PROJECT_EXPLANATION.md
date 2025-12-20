# CineBook - Movie Ticket Booking Application

## Project Overview

**CineBook** is a modern, cross-platform movie ticket booking application built with Flutter. The application allows users to browse movies, select seats, and book tickets seamlessly. It integrates with TMDB (The Movie Database) API for real-time movie data and uses Firebase for authentication and data persistence.

---

## 1. Project Introduction

### Purpose
CineBook is designed to provide a complete movie ticket booking experience with:
- User authentication and profile management
- Real-time movie listings from TMDB API
- Interactive seat selection
- Secure booking and payment processing
- Booking history management

### Technology Stack
- **Frontend Framework**: Flutter (Dart)
- **State Management**: GetX
- **Backend Services**: 
  - Firebase Authentication
  - Cloud Firestore
- **External APIs**: TMDB (The Movie Database) API
- **Architecture Pattern**: MVC (Model-View-Controller) with GetX

---

## 2. Application Architecture

### Project Structure
```
lib/
├── main.dart                    # Application entry point
├── app/
│   ├── modules/                # Feature modules
│   │   ├── auth/              # Authentication (Login, Register)
│   │   ├── home/              # Home screen with movie listings
│   │   ├── movie_details/     # Movie details and showtime selection
│   │   ├── seat_selection/    # Interactive seat selection
│   │   ├── booking_summary/   # Booking review
│   │   ├── payment/           # Payment processing
│   │   ├── my_bookings/       # Booking history
│   │   ├── all_movies/        # Browse all movies
│   │   └── profile/           # User profile management
│   ├── routes/                # Route definitions
│   ├── bindings/              # Dependency injection
│   ├── data/                  # Data models and services
│   ├── widgets/               # Reusable UI components
│   ├── theme/                 # App theme configuration
│   └── utils/                 # Utility functions
└── services/                  # Firebase and booking services
```

### Design Pattern
- **GetX State Management**: Reactive programming for UI updates
- **Dependency Injection**: Using GetX Bindings for controller initialization
- **Service Layer**: Separate services for Firebase and external APIs
- **Modular Architecture**: Each feature is self-contained in its module

---

## 3. Key Features & Modules

### 3.1 Authentication Module (`auth/`)
**Location**: `lib/app/modules/auth/`

**Features**:
- **User Registration**:
  - Email/password signup
  - Profile information collection (name, address, city, pincode)
  - Data stored in Firebase Authentication and Firestore
  
- **User Login**:
  - Secure email/password authentication
  - Session management with Firebase Auth
  - Automatic redirect to home after successful login

**Implementation**:
- Uses `FirebaseService` for authentication
- Form validation for email and password
- Error handling for authentication failures

### 3.2 Home Module (`home/`)
**Location**: `lib/app/modules/home/`

**Features**:
- **Movie Discovery**:
  - "Now Showing" section with currently available movies
  - "Coming Soon" section with upcoming releases
  - Real-time data fetching from TMDB API
  
- **Search Functionality**:
  - Real-time movie search by title and genre
  - Filters both "Now Showing" and "Coming Soon" sections
  
- **User Location Display**:
  - Shows user's city from profile
  - Fallback to default city (Ahmedabad)

**Technical Highlights**:
- Integrates with `TmdbService` to fetch live movie data
- Fallback to mock data if API fails
- Reactive search filtering with GetX observables

### 3.3 Movie Details Module (`movie_details/`)
**Location**: `lib/app/modules/movie_details/`

**Features**:
- **Movie Information**:
  - Poster display
  - Title, rating, genre, duration
  - Movie description
  
- **Showtime Selection**:
  - Date selection (Today, Tomorrow, and future dates)
  - Time slot selection (multiple showtimes)
  - Navigation to seat selection with selected movie and showtime

**Data Flow**:
- Receives movie object via route arguments
- User selects date and time
- Passes data to seat selection module

### 3.4 Seat Selection Module (`seat_selection/`)
**Location**: `lib/app/modules/seat_selection/`

**Features**:
- **Interactive Seat Map**:
  - 8 rows × 10 columns grid (80 seats total)
  - Visual representation of available, booked, and selected seats
  - Seat identification using row letters (A-H) and column numbers (1-10)
  
- **Seat Management**:
  - Toggle seat selection
  - Prevents selection of already booked seats
  - Real-time price calculation (₹250 per seat)
  
- **Booking Flow**:
  - Displays total price based on selected seats
  - Navigation to booking summary

**Technical Implementation**:
- Seat state management with GetX observables
- Grid layout with custom seat widgets
- Color coding: Available (white), Selected (amber), Booked (gray)

### 3.5 Booking Summary Module (`booking_summary/`)
**Location**: `lib/app/modules/booking_summary/`

**Features**:
- **Booking Review**:
  - Movie details
  - Show date and time
  - Selected seats list
  - Total amount calculation
  
- **Confirmation**:
  - User can review before payment
  - Proceed to payment page

### 3.6 Payment Module (`payment/`)
**Location**: `lib/app/modules/payment/`

**Features**:
- **Payment Methods**:
  - Multiple payment options (Credit Card, UPI, Net Banking, Wallet)
  - Payment gateway integration ready
  
- **Booking Confirmation**:
  - Saves booking to Firestore
  - Generates booking confirmation
  - Redirects to booking history

### 3.7 My Bookings Module (`my_bookings/`)
**Location**: `lib/app/modules/my_bookings/`

**Features**:
- **Booking History**:
  - Displays all user's past and upcoming bookings
  - Fetched from Firestore
  - Shows booking status (Confirmed, Cancelled, etc.)
  
- **Booking Details**:
  - Movie poster and title
  - Show date, time, and seats
  - Total amount paid
  - Booking date

### 3.8 All Movies Module (`all_movies/`)
**Location**: `lib/app/modules/all_movies/`

**Features**:
- **Movie Browse**:
  - Complete list of all movies
  - Filtered by category (Now Showing or Coming Soon)
  - Grid/list view of movies
  
- **Navigation**:
  - Direct navigation to movie details

### 3.9 Profile Module (`profile/`)
**Location**: `lib/app/modules/profile/`

**Features**:
- **User Profile**:
  - Display user information
  - Edit profile capabilities
  - Logout functionality

---

## 4. Core Services

### 4.1 FirebaseService (`lib/services/firebase_service.dart`)
**Responsibilities**:
- User authentication (sign in, sign up, sign out)
- User profile management (CRUD operations)
- Booking management (save, retrieve user bookings)
- City information storage and retrieval

**Key Methods**:
- `signInWithEmailAndPassword()`: User login
- `signUpWithEmailAndPassword()`: User registration
- `addBooking()`: Save booking to Firestore
- `getUserBookings()`: Retrieve user's booking history
- `getUserCity()`: Get user's city from profile

### 4.2 TmdbService (`lib/app/data/tmdb_service.dart`)
**Responsibilities**:
- Fetching movies from TMDB API
- Data transformation (TMDB format to app's Movie model)
- Error handling and timeout management

**Key Methods**:
- `fetchNowPlaying()`: Get currently showing movies
- `fetchUpcoming()`: Get upcoming movies
- `_fromTmdb()`: Convert API response to Movie object

**API Integration**:
- Base URL: `https://api.themoviedb.org/3`
- Endpoints: `/movie/now_playing` and `/movie/upcoming`
- API key stored in `TmdbConfig`

### 4.3 TemporaryBookingService (`lib/services/temporary_booking_service.dart`)
**Responsibilities**:
- Temporary storage of booking data during booking flow
- Data passing between modules

---

## 5. Data Models

### Movie Model (`lib/app/data/mock_movies.dart`)
```dart
class Movie {
  final String id;
  final String title;
  final double rating;
  final String posterUrl;
  final bool isNowShowing;
  final String genre;
  final String duration;
}
```

**Usage**:
- Primary data structure for movies
- Used throughout the application
- Compatible with TMDB API response

---

## 6. Routing & Navigation

### Route Configuration (`lib/app/routes/`)
- **GetX Routing**: Named routes using GetX router
- **Initial Route**: `/login`
- **Route Definitions**: All routes defined in `app_routes.dart`

### Navigation Flow:
```
Login → Register
  ↓
Home → Movie Details → Seat Selection → Booking Summary → Payment → My Bookings
  ↓
All Movies → Movie Details
  ↓
Profile
```

### Route List:
- `/login`: Login screen
- `/register`: Registration screen
- `/home`: Home screen with movie listings
- `/movie-details`: Movie detail and showtime selection
- `/seat-selection`: Interactive seat selection
- `/booking-summary`: Booking review
- `/payment`: Payment processing
- `/my-bookings`: Booking history
- `/all-movies`: Browse all movies
- `/profile`: User profile

---

## 7. State Management (GetX)

### Reactive Programming:
- **Observables**: Using `.obs` for reactive variables
- **Obx Widgets**: Automatic UI updates when observables change
- **Controllers**: Business logic separated from UI

### Example Pattern:
```dart
class HomeController extends GetxController {
  final nowShowing = <Movie>[].obs;
  final searchQuery = ''.obs;
  
  void updateSearch(String value) {
    searchQuery.value = value;
  }
}
```

**Benefits**:
- Minimal boilerplate code
- Automatic dependency tracking
- Efficient rebuilds
- Easy testing

---

## 8. UI/UX Design

### Theme (`lib/app/theme/app_theme.dart`)
- **Dark Theme**: Modern dark UI with amber accents
- **Color Scheme**: 
  - Primary: Amber
  - Background: Deep dark (#0F0F12)
  - Cards: Dark gray (#1A1A1F)
- **Material Design 3**: Modern design principles

### Custom Widgets (`lib/app/widgets/`)
1. **MovieCard**: Reusable movie card component
2. **SeatWidget**: Interactive seat selection widget
3. **SectionTitle**: Section headers with action buttons
4. **CustomButton**: Styled button component

### Design Features:
- Gradient backgrounds
- Smooth animations
- Responsive layouts
- Glassmorphism effects
- Shadow effects for depth

---

## 9. Firebase Integration

### Firebase Services Used:
1. **Firebase Authentication**:
   - Email/password authentication
   - User session management
   - Secure user authentication

2. **Cloud Firestore**:
   - User profiles storage
   - Bookings collection
   - Real-time data synchronization

### Data Structure:
```
Firestore Collections:
- users/
  - {userId}/
    - email
    - displayName
    - address
    - city
    - pincode
    - createdAt
    
- bookings/
  - {bookingId}/
    - userId
    - title
    - poster
    - date
    - time
    - seats (array)
    - total
    - status
    - method
    - createdAt
```

---

## 10. API Integration

### TMDB API Integration:
- **Purpose**: Fetch real-time movie data
- **Endpoints**:
  - Now Playing: `/movie/now_playing`
  - Upcoming: `/movie/upcoming`
- **Data Mapping**: Converts TMDB response to app's Movie model
- **Error Handling**: Fallback to mock data if API fails
- **Image URLs**: Constructs full poster URLs from TMDB image paths

---

## 11. Key Functionalities Explained

### 11.1 Search Functionality
**Implementation**: 
- Search bar in home screen
- Real-time filtering as user types
- Searches movie titles and genres
- Case-insensitive search
- Filters both "Now Showing" and "Coming Soon" sections

**Technical Details**:
- Uses GetX reactive variables
- Filtered lists computed based on search query
- Empty states for no results

### 11.2 Seat Selection
**Implementation**:
- Grid layout (8×10 = 80 seats)
- State management for booked/available/selected seats
- Real-time price calculation
- Visual feedback for seat states

**Logic**:
- Seat ID format: Row letter + Column number (e.g., A1, B5)
- Prevents double booking
- Toggle selection on tap

### 11.3 Booking Flow
**Sequence**:
1. Select movie from home/all movies
2. Choose date and time
3. Select seats
4. Review booking summary
5. Process payment
6. Save to Firestore
7. Show in booking history

### 11.4 Error Handling
- **API Errors**: Fallback to mock data
- **Authentication Errors**: User-friendly error messages
- **Network Errors**: Timeout handling with informative messages
- **Empty States**: Graceful handling when no data available

---

## 12. Security Features

1. **Authentication**: Secure Firebase Authentication
2. **Data Validation**: Form validation on user inputs
3. **User Isolation**: Bookings are user-specific (filtered by userId)
4. **Secure Storage**: Sensitive data stored in Firestore with proper access rules

---

## 13. Platform Support

- **Android**: Full support
- **iOS**: Full support
- **Web**: Full support (Firebase configured for web)
- **Windows/Linux/macOS**: Platform folders present

---

## 14. Dependencies

**Key Packages**:
- `get: ^4.7.3` - State management and routing
- `firebase_core: ^4.3.0` - Firebase initialization
- `firebase_auth: ^6.1.3` - Authentication
- `cloud_firestore: ^6.1.1` - Database
- `http: ^1.6.0` - API calls

---

## 15. Future Enhancements (Optional for Discussion)

1. **Real-time Seat Availability**: Integrate real-time updates for seat availability
2. **Multiple Cinemas**: Support for multiple cinema locations
3. **Rating & Reviews**: User reviews and ratings for movies
4. **Push Notifications**: Booking confirmations and reminders
5. **Offline Support**: Cached data for offline browsing
6. **Payment Gateway Integration**: Actual payment processing
7. **Social Features**: Share bookings, invite friends
8. **Advanced Filtering**: Filter by genre, language, rating

---

## 16. Testing Considerations

- Unit tests for controllers
- Widget tests for UI components
- Integration tests for booking flow
- API mocking for TMDB service tests

---

## 17. Deployment

- Firebase project configured
- Build configurations for Android, iOS, and Web
- Environment-specific configurations ready

---

## Conclusion

CineBook is a comprehensive movie ticket booking application demonstrating:
- Modern Flutter development practices
- Integration with external APIs (TMDB)
- Firebase backend services
- GetX state management
- Clean architecture and code organization
- User-friendly UI/UX design
- Complete booking workflow

The application is production-ready with proper error handling, data persistence, and user management features.


