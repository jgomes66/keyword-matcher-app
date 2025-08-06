# Keyword Matcher App

A Flutter mobile application that uses Google ML Kit to detect specific keywords in images. The app can take photos or select images from the gallery, then uses optical character recognition (OCR) to find hard-coded keywords within the text.

## What It Does

- **Takes photos** using your device's camera
- **Selects images** from your gallery
- **Extracts text** from images using Google ML Kit
- **Finds keywords** that match a predefined list
- **Shows results** with both full and partial matches

## Hard-Coded Keywords

The app looks for these specific keywords:
- test, transforms, process, beautiful, experiences
- single, desk, bed, base, build, act

## Features

- **Full Matches**: Finds exact keyword matches
- **Partial Matches**: Finds keywords embedded in longer words (e.g., "test" in "testing")
- **Camera Integration**: Take photos directly in the app
- **Gallery Upload**: Select existing images from your device
- **Real-time Processing**: Shows results immediately after image analysis

## How to Use

1. **Open the app** on your Android device
2. **Tap the camera button** (📷) to take a photo
3. **Or tap the gallery button** (📁) to select an image
4. **Wait for processing** - the app will extract text from the image
5. **View results** - matched keywords will be displayed

## Technologies Used

- **Flutter**: Cross-platform mobile development framework
- **Google ML Kit**: Text recognition and OCR capabilities
- **Provider**: State management for the app
- **Image Picker**: Camera and gallery access

## Getting Started

### Prerequisites
- Flutter SDK installed
- Android Studio or VS Code
- Android device or emulator

### Installation
```bash
# Clone the repository
git clone https://github.com/your-username/keyword-matcher-app.git

# Navigate to the project
cd keyword-matcher-app

# Install dependencies
flutter pub get

# Run the app
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── keyword_match.dart    # Data model for matches
├── providers/
│   └── text_match_provider.dart  # Business logic
└── screens/
    └── text_match_screen.dart    # Main UI
```

## Testing

The app works best with:
- **Clear, readable text** in images
- **Good lighting** for camera photos
- **High contrast** between text and background

## Demo

For testing, try uploading images containing:
- The exact keywords: "test beautiful process"
- Partial matches: "testing transformation processing"
- Mixed content: "I am testing the beautiful process today"

## License

This project was created for educational purposes and demonstration of Flutter and ML Kit integration.
