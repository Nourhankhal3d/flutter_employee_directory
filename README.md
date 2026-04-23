# 📱 Flutter Employee Directory

A modern Flutter application for browsing an employee directory with offline caching capabilities. Fetches employee data from a REST API and provides a smooth user experience with loading states, error handling, and cached data display.

## ✨ Features

| Feature | Description |
|---------|-------------|
| 🔍 Employee Listing | Display list of employees with name, age, and salary |
| 💾 Offline Caching | Cache employee data locally using SharedPreferences |
| 🔄 Pull to Refresh | Manual refresh option to fetch latest data |
| 🚨 Error Handling | Graceful error handling with retry options |
| 📱 Responsive UI | Clean, dark-themed UI with Material Design 3 |
| 👤 Employee Details | Detailed view for each employee with formatted salary |

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point
├── models/
│   └── employee.dart            # Employee data model
├── services/
│   ├── employee_api_service.dart # API service with Dio
│   └── cache_service.dart       # Caching with SharedPreferences
├── screens/
│   ├── employee_list_screen.dart # Main list screen
│   └── employee_details_screen.dart # Employee details screen
├── utils/
│   └── app_theme.dart           # App constants, theme, and utilities
└── widgets/
    ├── loading_indicator.dart   # Loading spinner widget
    ├── error_display.dart       # Error display with retry
    ├── employee_list_tile.dart  # Employee list item
    └── widgets.dart             # Widget exports
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (^3.10.1)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/flutter_employee_directory.git
   cd flutter_employee_directory
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📦 Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `dio` | ^5.4.0 | HTTP client for API requests with timeout and error handling |
| `shared_preferences` | ^2.2.2 | Local storage for caching employee data |

## 🔗 API Reference

### Endpoint
```
GET https://dummy.restapiexample.com/api/v1/employees
```

### Response Format
```json
{
  "status": "success",
  "data": [
    {
      "id": "1",
      "employee_name": "Tiger Nixon",
      "employee_salary": "320800",
      "employee_age": "61"
    }
  ]
}
```

## 🛠️ Key Implementation Details

### Employee Model
- **Fields**: `id`, `name`, `salary`, `age` (all required)
- **Serialization**: `fromJson()` factory with `int.tryParse()` for string-to-int conversion
- **Deserialization**: `toJson()` method for caching compatibility

### API Service (Dio)
- **Base URL**: `https://dummy.restapiexample.com/api/v1`
- **Timeouts**: 10 seconds for connect and receive
- **Error Handling**: Maps Dio exceptions to user-friendly messages
- **Response Parsing**: Extracts `"data"` array and converts to `Employee` objects

### Cache Service (SharedPreferences)
- **Keys**: `'cached_employees'` for data, `'cache_date'` for timestamp
- **Storage**: JSON-encoded employee list with ISO8601 timestamp
- **Operations**: Save, load, check existence, and clear cache

### List Screen (Cache-First Strategy)
- **Loading Flow**: 
  1. Load cached data immediately (if available)
  2. Fetch fresh data from API in background
  3. Update UI with fresh data on success
  4. Fall back to cached data on error
- **UI States**: Loading indicator, error display with retry, cached data banner
- **Refresh**: Manual refresh button and automatic retry on error

## 🧹 Code Quality

- **Linting**: Uses `flutter_lints` for code quality enforcement
- **Architecture**: Clean separation of concerns (models, services, screens, widgets)
- **Error Handling**: Comprehensive error catching with user-friendly messages
- **Performance**: Efficient list rendering with `ListView.builder`
- **Accessibility**: Proper semantic widgets and contrast ratios
