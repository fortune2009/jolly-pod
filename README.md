# Jolly Podcast App

A Flutter podcast application that allows users to login, browse podcasts, and play audio content.

## Features

- User authentication with phone number and password
- Podcast list display with thumbnails and titles
- Audio playback with play/pause controls
- Seek functionality with 10-second forward/backward
- Token-based authentication with persistent storage
- Clean error handling and loading states

## Project Structure

```
lib/
├── models/
│   ├── user.dart          # User model for authentication
│   └── podcast.dart       # Podcast model
├── services/
│   ├── api_service.dart   # HTTP API calls
│   └── storage_service.dart # Token persistence
├── providers/
│   ├── auth_provider.dart     # Authentication state management
│   ├── podcast_provider.dart  # Podcast list state management
│   └── audio_provider.dart    # Audio playback state management
├── views/
│   ├── login_screen.dart         # Login interface
│   ├── podcast_list_screen.dart  # Podcast grid display
│   └── podcast_player_screen.dart # Audio player interface
└── main.dart              # App entry point
```

## Dependencies

- **provider**: State management
- **http**: API communication
- **audioplayers**: Audio playback functionality
- **shared_preferences**: Token storage

## Setup Instructions

1. Ensure Flutter is installed and configured
2. Clone this repository
3. Navigate to the project directory
4. Run `flutter pub get` to install dependencies
5. Run `flutter run` to start the application

## API Integration

The app integrates with the Jolly Podcast API:
- Base URL: `http://13.49.46.240:9000/api`
- Login endpoint: `/login`
- Podcasts endpoint: `/podcasts`

## Test Credentials

- Phone: `08114227399`
- Password: `Development@101`

## State Management Approach

Using **Provider** for state management with three main providers:
- `AuthProvider`: Handles login/logout and authentication state
- `PodcastProvider`: Manages podcast list fetching and display
- `AudioProvider`: Controls audio playback functionality

## Assumptions Made

1. API returns podcast data with `id`, `title`, `thumbnail`, and `audioUrl` fields
2. Authentication token is returned in login response as `token` field
3. Bearer token authentication for protected endpoints
4. Audio files are accessible via direct URL streaming

## Improvements with More Time

1. **Enhanced UI**: Implement pixel-perfect Figma design with custom styling
2. **Offline Support**: Cache podcasts and enable offline playback
3. **Advanced Audio Features**: Playlist support, background playback, speed control
4. **Error Handling**: More granular error messages and retry mechanisms
5. **Testing**: Unit tests for providers and integration tests for API calls
6. **Performance**: Image caching, lazy loading, and memory optimization
7. **Accessibility**: Screen reader support and keyboard navigation
8. **Analytics**: User behavior tracking and crash reporting

## Running the App

```bash
flutter pub get
flutter run
```

The app will start with the login screen. Use the provided test credentials to authenticate and access the podcast list.
