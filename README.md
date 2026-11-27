# Shodmon VPN — starter project

This is a Flutter UI starter for Android and iOS. It includes a six-language interface (Tajik, Russian, Uzbek, Kyrgyz, Turkish, Persian), a demo connect button, language selection, and draft settings for auto-connect and per-app routing.

## Important
The connect button in this starter is a UI demonstration only. It does NOT establish a VPN tunnel. A real VPN requires:
- a rented/managed VPN server and valid user credentials;
- a maintained native VPN integration for Android and iOS;
- platform permissions, lifecycle handling, DNS/routing, and security review;
- a backend for accounts, trial expiry, subscription validation, and payment processing.

The per-app list and auto-connect controls are also UI drafts until connected to native VPN APIs. iOS restricts per-app VPN routing for ordinary consumer apps; Android offers more flexibility.

## Build
Install Flutter, then run:
```bash
flutter pub get
flutter run
```
