## Login credentials
email: brain@station.com
password: 1234

###
App follows clean architecture principles and separates code into three layers: data, domain and presentation. On the limited time
provided I was able to complete the following tasks:
 - login, validate form inputs, generate and persist session token 
 - logout, remove session token 
 - show transaction as list 
I have made centralized network client using dio and retrofit and as instructed I did typed error handling. 
I have managed to write testable, readable and maintainable code but due to time limit I was unable to write any test cases. 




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

