# Horizon Bank iOS Assessment

A simplified retail banking app built with SwiftUI. The app shows a lightweight splash experience, validates mock login credentials, loads a customer from JSONPlaceholder, and presents locally mocked bank accounts across an authenticated tab interface.

## Run

1. Open `KPMGBank.xcodeproj` in Xcode.
2. Select the `KPMGBank` scheme and an iPhone simulator.
3. Run with **⌘R**.
4. Sign in with:
   - Username: `testuser`
   - Password: `Password123`

Run the unit tests with **⌘U**.

## Architecture and decisions

The app uses a small MVVM-style structure:

- SwiftUI views render state and handle navigation.
- `@Observable`, main-actor view models own screen and session state.
- `CustomerService` is a protocol boundary injected into `HomeViewModel`.
- `APIClient` uses `URLSession` with async/await and decodes the first JSONPlaceholder user.
- Account data is local because the public API has no banking information.
- A single `HomeViewModel` belongs to the authenticated session, preventing repeated requests when switching tabs.
- Swift Testing tests use a deterministic stub service and never call the live network.

No third-party dependencies are used.

## Included behavior

- Splash/launch branding with no artificial delay
- Login validation and user-friendly errors
- API loading, success, failure, retry, and pull-to-refresh states
- Home, Payments, Cards, and Profile tabs shown only after login
- Three mocked accounts with GBP balances
- Logout
- Dynamic Type-friendly system fonts and VoiceOver labels
- Light and dark appearance support
- Four unit tests covering login and customer retrieval

## Limitations

Authentication and account data are intentionally mocked and no credentials are persisted. Payments and Cards are placeholders. The app does not implement a production banking security model or offline cache.
