# Mediacite - Flutter project skeleton

This archive contains a minimal Flutter project structure (Dart files only) that implements the key parts of the "Mediacité" app:
- Models, Services (Firebase), Controllers, Views, Widgets, Utils
- Provider-based state management
- Basic Firebase service examples

How to use:
1. Create a new Flutter project or copy these files into your existing `lib/` folder.
2. Add Firebase configuration for Android/iOS (google-services files) and initialize Firebase in `main.dart`.
3. Run `flutter pub get` and then `flutter run`.

Folders included:
- lib/
  - models/
  - services/
  - controllers/
  - views/
  - widgets/
  - utils/

This is a skeleton intended to accelerate development. Many parts (detailed UI, error handling, production configs) should be completed.


## Firebase setup
1. Add your `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) to the project.
2. In `main.dart` Firebase is initialized with `Firebase.initializeApp()`.
3. Update Firestore rules using `firestore.rules` provided.
