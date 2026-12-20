# transcript

<br />
<div align="center">
  <a href="https://github.com/gabrielgits/transcriptapp">
    <img src="assets/images/icons/app_icon.png" alt="Icon" width="80" height="80">
  </a>

  <h2 align="center">Transcript</h2>

  <p align="center">
Transcript is an all-in-one student evaluation system designed to streamline the process of managing academic assessments, exams, grades, and attendance.
    <br />
    <strong>Available platforms</strong>
    <br />
    <div>
    <a href="https://github.com/gabrielgits/fegi/raw/main/setup/Output/fegi-setup-win.exe"><img width="15px" src="./assets/images/icons/platforms/windows.png">&nbsp;<label>Android&nbsp;&nbsp;</label></a>
    <img width="15px" src="./assets/images/icons/platforms/mac.png">&nbsp;<label>IOs&nbsp;&nbsp;</label>
    </div>
  </p>
</div>

## Download:

<p align="center">
<a><img width="450" height="400" src="./setup/screenshot/setup_win.png" /></a>
<a><img width="450" height="400"  src="./setup/screenshot/setup_mac.png" /></a>
</p>

## Features

  * Seamless Assessment Management: Easily create, distribute, and grade assessments and exams with user-friendly tools.

  * Comprehensive Grading: Automatically calculate and record students' grades and points, ensuring accurate and efficient grade management.

  * Attendance Tracking: Keep track of student attendance with real-time updates and notifications, helping to identify patterns and improve participation.

  * Cross-Platform Availability: Accessible on Android, iPhone, and the web, providing flexibility and convenience for all users.

  * User-Friendly Interface: Intuitive design makes it easy for educators to navigate and manage student information efficiently.

  * Secure Data Management: Ensure student data is kept safe with robust security measures and encryption.


# Development

This project is a Flutter application.

Before running the project, you will need to install Flutter on your system.

You can effortlessly install Flutter on your system using the provided setup instructions above.

## Add dependency

After cloning the repository, run 'pub get' to install all dependencies

```console
$ flutter pub get
```

## Depedencies

This APP has the following dependencies:

- [flutter](https://flutter.dev/): Main sdk.

### ui:
- [bform](https://pub.dev/packages/bform): Form UI components.
- [inani](https://github.com/gabrielgits/inani.git): Flutter Package to help you animate your widgets on entry.
- [carousel_slider](https://pub.dev/packages/carousel_slider): A carousel slider widget.

### utils:
- [expt](https://github.com/gabrielgits/expt.git): Dart package to help you handling with exception.
- [alertshow](https://github.com/gabrielgits/alertshow.git): Flutter package to show diferents types of alert message.
- [easy_localization](https://pub.dev/packages/easy_localization): Localization and Internationalization.
- [freezed](https://pub.dev/packages/freezed): Code generator for data-classes/unions/pattern-matching/cloning.
- [url_launcher](https://pub.dev/packages/url_launcher): Plugin for launching a URL.

### state management and dependency injection:
- [flutter_riverpod](https://pub.dev/packages/flutter_riverpod): A state-management library that: catches programming errors at compile time rather than at runtime, removes nesting for listening/combining objects, ensures that the code is testable.
- [get_it](https://pub.dev/packages/get_it): dependency injection.

### backend (Firebase):
- [firebase_core](https://pub.dev/packages/firebase_core), [firebase_auth](https://pub.dev/packages/firebase_auth), [cloud_firestore](https://pub.dev/packages/cloud_firestore), [cloud_functions](https://pub.dev/packages/cloud_functions), [firebase_storage](https://pub.dev/packages/firebase_storage).

## Backend

The app runs entirely on Firebase (project `transcript-app-gv`): Auth, Cloud Firestore, Cloud Functions
(`functions/`, TypeScript) and Storage. The former Laravel/MySQL backend (`transcriptweb`) is no longer used.
The teacher/admin panel is part of this app (Flutter Web, `/admin`).

Full contract (collections, rules, callables, triggers): [docs/firebase-backend.md](docs/firebase-backend.md).

### Run locally with the emulators

Requires Node 22, the Firebase CLI and **JDK 25+** (needed by the emulators).

```console
$ npm --prefix functions install
$ npm --prefix functions run build
$ firebase emulators:start --only auth,firestore,functions,storage
$ npm --prefix functions run seed          # sample data, password: transcript123
$ flutter run --dart-define=USE_EMULATORS=true
```

Seed accounts: `admin@transcript.ao`, `professor@transcript.ao`, students `923000001`–`923000003`.

### Tests

```console
$ flutter test
$ npm --prefix functions test              # grading and final-score logic
$ npm --prefix functions run test:rules    # Firestore security rules
```

### Deploy

One-time setup in the Firebase console: enable the Cloud Firestore API and create the database in
`europe-west1`, enable the Email/Password sign-in provider, and upgrade the project to the Blaze plan
(required by Cloud Functions and the scheduled function).

```console
$ firebase deploy --only firestore,storage,functions
$ flutter build web && firebase deploy --only hosting
$ GOOGLE_APPLICATION_CREDENTIALS=key.json npm --prefix functions run make-admin -- you@example.com "Your Name"
```

The first admin must already exist in Firebase Auth (create it in the console), then run `make-admin`.
