# ePay Flutter v1.3.0

A fresh Flutter application for browsing NGO beneficiaries, recording donation details locally, and generating shareable PDF e-receipts.

## Requirements
- Flutter stable (Dart 3.3 or newer)
- Android Studio / Android SDK
- Android device or emulator

## Run
```powershell
flutter doctor
flutter pub get
flutter run
```

## Build APK
```powershell
flutter build apk --release
```
APK output: `build/app/outputs/flutter-apk/app-release.apk`

## Features
- Home dashboard with donation totals and recent activity
- NGO directory with live search, category filters and favourites
- Zakat and Sadqah donation flow
- Donor, beneficiary, bank and amount validation
- Review and confirmation screen
- Local SQLite donation history
- Unique ePay reference IDs
- PDF e-receipt preview, printing and sharing
- Amount in words (Pakistani numbering: crore, lakh, thousand)
- Responsive Material 3 layouts and bottom navigation

## Important payment boundary
This project is an offline donation-recording application. Confirming a donation saves a local ePay record only. It does not connect to a bank, debit an account, transfer funds, or verify settlement. The receipt is an ePay-generated record, not a bank-issued transaction slip.

## Project structure
```text
lib/
  main.dart
  models/donation.dart
  services/app_state.dart
  services/database_service.dart
  services/receipt_service.dart
  screens/
    app_shell.dart
    home_screen.dart
    ngo_screen.dart
    donation_form_screen.dart
    confirmation_screen.dart
    receipt_screen.dart
    history_screen.dart
    profile_screen.dart
```

## Design note
The visual direction uses an independent ePay identity with deep purple, emerald and gold accents. The supplied Figma file could not be inspected in this build because the connected Figma service returned a plan usage limit. Therefore this is a functional implementation based on the written requirements and the uploaded one-page Meezan receipt reference, not a verified pixel-perfect reproduction of every Figma frame.
