# Library Manager

A simple, teaching‑focused Flutter web app that demonstrates clean structure,
state management with Provider, and testing. It manages Books, Members, and
Loans using an in‑memory repository and shows a top navigation using a TabBar.

## Project layout (layers)

- lib/models: Immutable domain models (`Book`, `Member`, `Loan`).
- lib/data: Repository abstraction (`LibraryRepository`) and an in‑memory
  implementation for learning and tests.
- lib/controllers: `LibraryController` (ChangeNotifier) holds app state and
  business logic. Widgets listen to it via Provider.
- lib/ui: `LibraryApp` + pages (`BooksPage`, `MembersPage`, `LoansPage`).

Why this structure? Separating concerns makes code testable and maintainable:
UI is dumb, controller contains behavior, repository hides data access.

## Run the web app

1. Install Flutter (stable) and enable web: `flutter config --enable-web`.
2. Get packages: `flutter pub get`
3. Run on Chrome: `flutter run -d chrome`

## Run tests

- All tests: `flutter test`
- Single file: `flutter test test/widget_test.dart`

Tests cover:
- Repository (unit): add/list/remove, create loan
- Controller (unit): add member/book and create loan
- Widgets: top navigation tabs and add‑book flow

Notes: Each test file starts with comments showing test commands. Read the
widget tests to learn how to pump widgets and interact with UI.

## Code style and best practices

- Models are immutable: easier reasoning and fewer bugs.
- Provider + ChangeNotifier: simple and well‑supported state management.
- Repository pattern: decouple data from UI/business logic.
- Keys in widgets: improve testability by making finders stable.
- Comments explain design choices so newcomers can learn as they read.
