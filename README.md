# My Items - Flutter Task Management App

A simple, elegant Flutter application for managing items (tasks, notes, or shopping items) with full CRUD operations, theme support, and data persistence.

## Features

- ✅ **List View**: Display all items in a clean, card-based interface
- ✅ **Add Items**: Create new items with title and description
- ✅ **Edit Items**: Tap any item to edit its details
- ✅ **Delete Items**: Swipe left on any item to delete (with confirmation)
- ✅ **Data Persistence**: All items are saved locally using SharedPreferences
- ✅ **Theme Toggle**: Switch between light and dark themes
- ✅ **Responsive Design**: Adapts to different screen sizes using flutter_screen_util
- ✅ **Pull to Refresh**: Refresh the list by pulling down
- ✅ **Empty State**: Beautiful empty state when no items exist
- ✅ **Undo Delete**: Undo deleted items via snackbar action

## Architecture & Approach

### State Management: Riverpod

The app uses **Flutter Riverpod** for state management, following best practices:

- **Separation of Concerns**: Business logic is separated from UI
- **Reactive Updates**: UI automatically updates when state changes
- **Provider-based Architecture**: 
  - `itemsProvider`: Manages the list of items
  - `themeModeProvider`: Manages theme preferences
  - `storageServiceProvider`: Provides storage service instance

### Project Structure

```
lib/
├── main.dart                 # App entry point with Riverpod setup
├── models/
│   └── item.dart            # Item data model
├── services/
│   └── storage_service.dart # Data persistence layer
├── providers/
│   ├── items_provider.dart  # Items state management
│   └── theme_provider.dart  # Theme state management
├── screens/
│   ├── home_screen.dart     # Main screen with item list
│   └── edit_item_screen.dart # Add/Edit item screen
├── widgets/
│   ├── item_card.dart       # Reusable item card widget
│   ├── item_form.dart       # Reusable form widget
│   ├── empty_state.dart     # Empty state widget
│   └── theme_toggle_button.dart # Theme toggle widget
└── theme/
    └── app_theme.dart       # Theme configuration
```

### Design Principles

1. **Single Responsibility Principle**: Each widget/class has one clear purpose
2. **Reusability**: Custom widgets are extracted and reusable across the app
3. **Immutability**: Models are immutable with copyWith methods
4. **Clean Architecture**: Clear separation between UI, business logic, and data layers
5. **Performance**: Const constructors, efficient rebuilds, proper disposal

## Technologies & Libraries

### Core Dependencies

- **flutter_riverpod (^2.6.1)**: State management solution
  - Provides reactive state management
  - Enables dependency injection
  - Supports testing and debugging

- **shared_preferences (^2.3.2)**: Local data persistence
  - Stores items as JSON strings
  - Persists theme preferences
  - Simple key-value storage

- **flutter_screenutil (^5.9.0)**: Responsive design
  - Adapts UI to different screen sizes
  - Provides consistent spacing and sizing
  - Ensures UI looks good on all devices

### Why These Choices?

1. **Riverpod**: 
   - Type-safe state management
   - Better than Provider with compile-time safety
   - Excellent developer experience
   - Built-in testing support

2. **SharedPreferences**:
   - Simple and lightweight
   - Perfect for small to medium data sets
   - No additional setup required
   - Works across all platforms

3. **flutter_screenutil**:
   - Ensures consistent UI across devices
   - Follows the user's requirement for responsive design
   - Easy to use with .w, .h, .sp extensions

## Data Model

The `Item` model includes: 
- `id`: Unique identifier
- `title`: Item title (required)
- `description`: Item description (optional)
- `createdAt`: Creation timestamp
- `updatedAt`: Last update timestamp

Items are serialized to JSON for storage and deserialized when loaded.

## User Experience

### Adding Items
1. Tap the floating action button (+)
2. Enter title (required) and description (optional)
3. Tap "Save" to add the item

### Editing Items
1. Tap any item card
2. Modify title or description
3. Tap "Save" to update

### Deleting Items
1. Swipe left on any item
2. Confirm deletion in the dialog
3. Optionally undo via snackbar

### Theme Toggle
- Tap the theme icon in the app bar
- Toggles between light and dark mode
- Preference is saved and persists across app restarts

## Getting Started

### Prerequisites
- Flutter SDK (3.9.2 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd afrifounder_task
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

### Building

**Android:**
```bash
flutter build apk
```

**iOS:**
```bash
flutter build ios



''Images
<img width="1080" height="2280" alt="Screenshot_1762622763" src="https://github.com/user-attachments/assets/4136c196-959c-4338-b7d0-25a3f0abdff5" />
<img width="1080" height="2280" alt="Screenshot_1762622754" src="https://github.com/user-attachments/assets/15a1b297-2c85-4410-bcec-66da604c1458" />
<img width="1080" height="2280" alt="Screenshot_1762622745" src="https://github.com/user-attachments/assets/a0702f7f-75aa-4fc9-bed7-c9d0ef9dd68f" />
<img width="1080" height="2280" alt="Screenshot_1762622773" src="https://github.com/user-attachments/assets/0c4f365b-667d-480a-bd76-eaeec7071af1" />


This project is created as a task demonstration.

## Author
ADEDAYO VICTOR ADEFOLAIN
ADEDAYOVICTOR457@GMAIL.COM# AfrifounderTask
