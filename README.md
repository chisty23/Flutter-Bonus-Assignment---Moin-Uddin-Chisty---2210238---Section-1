# CSE464 Flutter Bonus Assignment

## Assignment purpose

A Flutter student-management application for the CSE464 bonus assignment. Student records are stored in Cloud Firestore and displayed as a live stream.

## Features

- Add a student with a seven-digit ID, name, department, and CGPA.
- Validate all fields before saving.
- Prevent duplicate student IDs.
- Store and update student records in Cloud Firestore.
- Display Firebase records in real time, with loading, error, and empty states.
- Keep the starter app's Provider setup, navigation, counter screen, and visual style.

## Technologies

- Flutter and Dart
- Firebase Core
- Cloud Firestore
- Provider

## Project structure

```text
lib/
  main.dart                         Firebase initialization and app providers
  models/student_model.dart         Student fields and JSON/map conversion
  provider/student_management_provider.dart
                                    Firestore add, update, and stream methods
  screens/add_students_page.dart    Student form and validation
  screens/student_list_page.dart    Live Firestore student list
  widgets/student_card.dart         Student record display
test/
  student_model_test.dart           Serialization tests
  widget_test.dart                  Student card widget test
```

## Firebase setup

Firebase configuration is intentionally not committed. The generated `lib/firebase_options.dart` and `android/app/google-services.json` are ignored by Git and must be created locally for your Firebase project.

1. In Firebase Console, create/use your own Firebase project, enable Cloud Firestore, and register an Android app with this application ID:

   ```text
   com.example.aut_cse464_class_project
   ```

2. Install the Firebase CLI and FlutterFire CLI, then sign in to your Firebase account:

   ```powershell
   npm install -g firebase-tools
   firebase login
   dart pub global activate flutterfire_cli
   ```

3. From the project root, configure the app with your own project ID (do not use another project's ID):

   ```powershell
   dart pub global run flutterfire_cli:flutterfire configure --project=YOUR_FIREBASE_PROJECT_ID --platforms=android
   ```

   Replace `YOUR_FIREBASE_PROJECT_ID` with the ID shown in your Firebase Console. This generates `lib/firebase_options.dart`, the Android `google-services.json`, and a fresh FlutterFire `firebase.json`. Do not send Firebase credentials or private keys.

4. In Firebase Console, create the `students` collection when the first record is saved. The app uses the student ID as each document ID. For the faculty's class demonstration, configure the Firestore rules as instructed by the faculty. Rules such as `allow read, write: if true;` are public and insecure; use them only for the required demonstration, never for a real deployment.

On Windows, if Flutter reports that building plugins requires symlink support, enable **Developer Mode** in **Settings > System > For developers**, then rerun the Flutter command.

## Run the application

After Firebase setup, connect an Android device/emulator (or select another configured platform) and run:

```powershell
flutter pub get
flutter run
```

## Add a student

Open **Add Student**, enter a name of at least five characters, a unique seven-digit student ID, a department, and a CGPA from 0 to 4, then select **Save Student**. A success message appears after Firestore confirms the write; duplicate IDs and Firebase errors are reported without clearing the form.

## View live student records

Open **Go TO STUDENT LIST**. The screen reads the `students` collection through Firestore snapshots and updates automatically when a record changes. Each card displays the student's name, ID, department, and CGPA.

## Screenshots

Add actual application screenshots here before submission.

## Demo video

Add the actual demo video link here after recording and uploading it.

## Submission checklist

- [ ] Configure the application with your own Firebase project and verify Firestore access.
- [ ] Run the app and demonstrate adding a student and viewing the live list.
- [ ] Capture and add genuine application screenshots.
- [ ] Record and upload the demonstration video; add its real link above.
- [ ] Review the final changes, then push them to your own GitHub repository.
- [ ] Submit the repository URL and video through the faculty's requested Google Classroom/Drive process.
