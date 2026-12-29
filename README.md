# MyDemoApp

A simplified retail demo app built for an iOS coding assessment.

## Run
1. Open `MyDemoApp.xcodeproj` in Xcode 16 or 26.x (iOS 17+).
2. Press Cmd+R for run the app in simulator. Press Cmd+U for tests.

For a real device, set your team and a unique bundle identifier under Signing & Capabilities.

## Architecture
Clean Architecture with MVVM, in one app target split by folder.

- **Domain**: models, repository protocols, login use case. No UI or networking.
- **Data**: URLSession repository (with DTO) and mock accounts.
- **Presentation**: UIKit view controllers that embed SwiftUI views, plus `@Observable` view models.
- **Coordinators**: all navigation. View controllers only report events through closures.
- **App**: app and scene delegates, dependency wiring.

## Environments
Schemes `-Development`, `-Staging` and `-Production` set the configuration, bundle ID, app name and `AppEnvironment`. All use the same public API for now. Run tests from Development.

## Core, strings and theme
-`Core` is a local core module folder with `AppTheme`, `AppText`, `AppTextField`, `AppSecureField`, `AppButton` and `AppImage`.
- Text is in `Localizable.xcstrings` (English only), accessed through `Strings`.
- Balances are masked until the user taps Show.

## Configuration and networking
- `Config/*.xcconfig` holds the base URL and mock credentials per environment. They end up in Info.plist, so never put real secrets there.
- `URLSessionNetworkService` is the single place for requests and common headers.
- `AppDependencies` creates login and home objects only when each flow starts.

## Decisions
- UIKit owns navigation and tabs: SwiftUI draws the content. `@Observable` needs iOS 17.
- URLSession with async/await is enough for one GET, so no third-party libraries.
- Initializer injection, so tests use a fake repository and no network.
- One `HomeViewModel` is shared by Home and Profile, so tab switches don't refetch.

## Extras
Logout, pull to refresh, retry, system dark mode.

## Limitations
- Login is mocked and the session is not persisted.
- Account data is hard-coded, no offline cache.
- Payments and Cards are placeholders.
- No account details screen or UI test.
- Strings are not localised.
