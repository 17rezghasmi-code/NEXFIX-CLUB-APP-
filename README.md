# NEXFIX CLUB

Flutter mobile app project for Android and iOS.

## Included in this source package
- Persian/English entry screen and language toggle
- Customer navigation: Home, Shop, Repairs, Account
- Product list, search, cart interaction
- Repair request form, tracking code and sample repair history
- Admin entry and dashboard UI
- Management sections for products, repairs, customers, orders, pickup, loyalty, notifications/SMS and reports
- Dark/light theme toggle

## Important implementation status
This is a functional UI prototype with local in-memory sample data. It is NOT yet a production service:
- Customer/admin authentication is not connected to a secure backend.
- Products, customers, orders and repairs are not stored in a cloud database.
- Payment gateway is not connected.
- Push notifications and SMS provider are not connected.
- Pickup dispatch, role permissions, reporting and admin edits need backend APIs.
- The admin login is intentionally demonstrative and must not be used as real security.

## Build an Android APK
Install Flutter SDK and Android Studio (Android SDK + platform tools), then run:

```bash
flutter pub get
flutter doctor
flutter build apk --release
```

APK output:
`build/app/outputs/flutter-apk/app-release.apk`

For iOS, build on macOS with Xcode:
```bash
flutter build ios --release
```

## Production integration checklist
1. Choose backend (e.g. Firebase or a secured custom API + PostgreSQL).
2. Implement phone/email authentication and server-side admin roles.
3. Persist products, inventory, carts, orders, customers, repair tickets and status history.
4. Connect a payment provider available in the operating country; verify payment server-side.
5. Add push notifications (FCM for Android and APNs configuration for iOS).
6. Add SMS provider credentials later; import customer phone numbers only with consent and protect them.
7. Implement pickup workflow, coupon validation, loyalty ledger, audit logs and analytics.
8. Add privacy policy, terms, app icons, signing keys, backups and store compliance.
