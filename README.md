## Login Credentials
| Field | Value |
|-------|-------|
| Email | brain@station.com |
| PIN | 1234 |

## Overview

The app is built on Clean Architecture, with a clear separation across **data**, **domain**, and **presentation** layers. Networking is handled through a centralised Dio + Retrofit client with typed error handling via a sealed `ResponseError` class.
This uses flutter_bloc for state management, auto_route for navigation and injectable plus getIt for dependency injection.

## Features



## Completed Features

- **Authentication** — form validation, session token generation and secure persistence via Keychain (iOS) / Keystore (Android)
- **Logout** — secure token removal with navigation back to login
- **Transactions** — list view with pull-to-refresh, local search, and error/empty states

## Notes

The codebase is structured for testability and maintainability. Unit and widget tests were scoped out due to time constraints but the architecture is fully test-ready.

### Security issues 🔴
1. Hardcoded credentials in source
   Mock email and PIN are embedded in the binary and can be extracted from any APK/IPA with basic tooling. Credentials must never live in source code.
2. Plain-text PIN comparison
   PINs are compared as raw strings. stored PINs must be hashed.
3. Token trusted without validation
   Any non-empty string in secure storage is accepted as a valid session. On a jailbroken/rooted device an attacker can write an arbitrary value and reach isSuccess. The token must be validated (JWT expiry or a /me call) before trusting it.

## 1. Initial Setup

To get started with the project, run the following commands:

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

Then, run the setup script to configure the environment:

```bash
# Make the script executable
chmod +x ./setup.sh

# Run the setup
./setup.sh
```

---

## 2. Git Branch & Commit Conventions

### Branch Naming

All branches must follow the format:

```
feat/<feature-name>
fix/<bug-name>
refactor/<refactor-name>
chore/<task-name>
```

### Commit Messages

All commits should follow the Conventional Commit format:

```
type: Short description (at least 3 characters)
```

Allowed types: `feat`, `fix`, `refactor`, `chore`, `docs`, `style`, `test`, `perf`, `ci`, `build`,
`wip`,
`revert`

Example:

```
feat: add localization support
fix: correct padding on lunch card
```

---

## 3. Localization (L10n)

To add new text for localization, run the provided script:

```bash
./l10n_generator.sh
```

* Specify the type as `text` when prompted.
* Access localized text in your code using:

```dart
context.l10n.text
```

## 4. Create a New Feature (Clean Architecture)

```bash
./create_feature.sh feature_name
```

This command automatically generates all required files for a new feature, following Clean
Architecture principles, including the **domain**, **data**, and **presentation** layers.

---

