# Jolly Podcast App 

A modern, feature-rich podcast streaming application built with Flutter. Discover, stream, and manage your favorite podcasts with an intuitive and beautiful interface.


##  Features

- **Browse Podcasts**: Discover top podcasts with a beautiful grid layout
- **Audio Streaming**: High-quality audio playback with playback controls
- **Episode Management**: View and play all episodes from your favorite shows
- **Real-time Progress**: Live playback progress with seek controls
- **Responsive UI**: Amazing design closely matching the original specifications

##  Steps to Run the Project

### Prerequisites

- Flutter SDK (3.0 or higher)
- Dart SDK (3.0 or higher)
- Android Studio / VS Code with Flutter extensions
- An Android/iOS device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/jolly_podcast_app.git
   cd jolly_podcast_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure API endpoint**
   
   Update the base URL in your providers if needed:
   ```dart
   // lib/providers/auth_provider.dart
   final String baseUrl = "http://13.49.46.240:9000";
   ```


4. **Run the app**
   ```bash
   flutter run
   ```

   Or for specific platforms:
   ```bash
   flutter run -d chrome        # Web
   flutter run -d android       # Android
   flutter run -d ios           # iOS
   ```

### Build for Production

**Android APK:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

**Web:**
```bash
flutter build web --release
```

## 🏗️ Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/                      # Data models
│   ├── auth_response.dart
│   ├── episode.dart
│   ├── login_request.dart
│   ├── login_response.dart
│   ├── user.dart
│   ├── podcast.dart
│   └── podcast_list_response.dart
├── providers/                   # State management
│   ├── auth_provider.dart
│   ├── podcast_provider.dart
│   └── player_provider.dart
├── screens/                     # UI screens
│   ├── login_screen.dart
│   ├── podcasts_screen.dart
│   ├── podcast_player_screen.dart
│   └──
├── services/                    # API & services
│   ├── auth_service.dart
│   └── api_service.dart
├── themes/                      # App theming
│   └── jolly_theme.dart
```

##  State Management Approach

### Provider Pattern

This project uses the **Provider** package for state management, chosen for its:

- **Simplicity**: Easy to understand and implement
- **Performance**: Efficient rebuilds with `Consumer` widgets
- **Scalability**: Works well for small to medium-sized apps
- **Flutter Integration**: Officially recommended by Flutter team

### Key Providers

1. **AuthProvider**
   - Handles user authentication (login/signup)
   - Manages authentication tokens
   - Uses Dio for HTTP requests
   - Automatic token injection via interceptors

2. **PodcastProvider**
   - Manages podcast data fetching and caching
   - Handles pagination and infinite scroll
   - Fetches episodes for specific podcasts
   - Error handling and loading states

3. **PlayerProvider**
   - Controls audio playback using `audioplayers` package
   - Manages playback state (play/pause/seek)
   - Tracks current position and duration
   - Handles skip forward/backward functionality

### Why Provider?

- **Separation of Concerns**: Business logic separated from UI
- **Reactive Updates**: UI automatically updates when state changes
- **Dependency Injection**: Easy to access providers throughout the app
- **Testing**: Easier to mock and test business logic

### Alternative Approaches Considered

- **Bloc**: More boilerplate but better for large, complex apps
- **Riverpod**: Modern alternative to Provider with compile-time safety
- **GetX**: Lighter weight but less type-safe

##  Assumptions Made

### API Structure

1. **Authentication Endpoints**
   - `POST /api/auth/login` - Accepts phone and password
   - `POST /api/auth/signup` - Accepts user registration data
   - Returns JWT token in response

2. **Podcast Endpoints**
   - `GET /api/podcasts?page={page}` - Returns paginated podcast list
   - `GET /api/podcasts/{id}/episodes` - Returns episodes for a podcast
   - Podcast model includes: id, name, creator, imageUrl

3. **Episode Structure**
   - Each episode has: id, title, description, audioUrl, duration
   - Audio files are accessible via direct URL streaming

4. **Response Format**
   ```json
   {
     "podcasts": [...],
     "episodes": [...],
     "token": "..."
   }
   ```

### User Experience

- Users must login before accessing podcasts
- Episodes are fetched on-demand when opening a podcast
- Network images load with error handling
- Follow/unfollow state persists during session only
- Audio continues playing when navigating between screens

### Technical

- Minimum SDK: Android 21 (Lollipop), iOS 12
- Internet connection required for streaming
- No offline download functionality in current version
- Images cached by default using Flutter's NetworkImage

##  What I Would Improve With More Time

### 1. Enhanced Features

- **Offline Mode**
  - Download episodes for offline listening
  - Cache podcast images and metadata
  - Sync downloaded content across devices

- **User Preferences**
  - Playback speed control (0.5x - 2x)
  - Sleep timer functionality
  - Custom themes (light/dark mode)
  - Notification controls for background playback

- **Social Features**
  - Share episodes with friends
  - Comment and rate episodes
  - Create and share playlists
  - Follow other users

### 2. Technical Improvements

- **State Management**
  - Migrate to **Riverpod** for better compile-time safety
  - Implement state persistence using `shared_preferences`
  - Add state restoration for app kills

- **Performance**
  - Implement proper image caching with `cached_network_image`
  - Add pagination optimization with `flutter_pagewise`
  - Lazy loading for episode lists
  - Memory leak detection and prevention

- **Testing**
  - Unit tests for providers and business logic
  - Widget tests for UI components
  - Integration tests for user flows
  - Mock API responses for testing

- **Architecture**
  - Implement Clean Architecture with separate layers
  - Add repository pattern for data management
  - Use dependency injection with `get_it`
  - Error handling with custom exceptions

### 3. User Experience

- **UI/UX Enhancements**
  - Skeleton loaders for better loading states
  - Smooth animations and transitions
  - Pull-to-refresh functionality
  - Better error messages with retry options

- **Accessibility**
  - Screen reader support
  - Larger touch targets
  - High contrast mode
  - Keyboard navigation

- **Analytics**
  - Track user behavior with Firebase Analytics
  - Monitor crashes with Crashlytics
  - A/B testing for feature improvements
  - Performance monitoring

### 4. Backend Integration

- **Real-time Features**
  - WebSocket for live podcast updates
  - Push notifications for new episodes
  - Real-time playback sync across devices

- **Advanced API Features**
  - GraphQL for efficient data fetching
  - Proper authentication refresh token flow
  - Rate limiting and retry logic
  - CDN integration for faster content delivery

### 5. DevOps & CI/CD

- **Automation**
  - GitHub Actions for automated testing
  - Automated builds and deployments
  - Version management and changelog generation
  - Code quality checks with linters

- **Monitoring**
  - Error tracking with Sentry
  - Performance monitoring
  - API response time tracking
  - User session recording

##  Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.0.0              # for state management
  dio: ^5.3.1                   # for HTTP client
  audioplayers: ^5.0.0          # for Audio playback
  shared_preferences: ^2.2.0    # for Local storage
```

##  Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

##  License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

##  Authors

- Ettu Habeeb - Initial work - [YourGitHub](https://github.com/HabeebEttu)

##  Acknowledgments

- Flutter team for the amazing framework
- Design inspiration from Bloocode Mobile
- Open source community for the packages used



Made with ❤️ using Flutter