# Reports Feature

## Overview
The Reports feature provides a comprehensive dashboard for viewing real estate statistics, charts, and analytics.

## Features Implemented

### 1. Statistics Cards
- **الكلية الاجمالية** (Total Amount): 50
- **عدد الوحدات** (Number of Units): 50
- **الدخل السنوي** (Annual Income): 515330
- **اجمالي المبيعات** (Total Sales): 50

### 2. Additional Statistics
- وحدات مباعة (Sold Units): 98
- وحدات متاحة (Available Units): 87
- وحدات محجوزة (Reserved Units): 65
- وحدات مسلمة (Delivered Units): 54

### 3. Charts
- **Line Chart**: Shows monthly sales trends with multiple data series
- **Pie Chart**: Displays property distribution in a donut chart format
- **Bar Chart**: Visualizes monthly sales data with grouped bars

## File Structure
```
lib/src/features/reports/
├── presentation/
│   ├── screens/
│   │   └── reports_screen.dart
│   ├── widgets/
│   │   ├── reports_body.dart
│   │   ├── statistic_card.dart
│   │   ├── sales_line_chart.dart
│   │   ├── property_pie_chart.dart
│   │   └── sales_bar_chart.dart
│   └── imports/
│       └── presentation_imports.dart
```

## How to Use

### 1. Navigate to Reports Screen
```dart
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const ReportsScreen(),
  ),
);
```

### 2. Or add to your navigation routes
```dart
// In your routes configuration
'/reports': (context) => const ReportsScreen(),
```

## Customization

### Update Statistics Values
Edit the values in `reports_body.dart`:
```dart
StatisticCard(
  title: 'الكلية الاجمالية',
  value: '50', // Change this value
  icon: Icons.account_balance_wallet_outlined,
  color: Colors.blue,
),
```

### Modify Chart Data
- **Line Chart**: Edit data points in `sales_line_chart.dart`
- **Pie Chart**: Adjust segments in `property_pie_chart.dart`
- **Bar Chart**: Update bar heights in `sales_bar_chart.dart`

## Future Enhancements
- Connect to real data from backend API
- Add date range filters
- Export reports to PDF
- Add more chart types (scatter, area charts)
- Implement drill-down functionality
- Add real-time data updates

## Notes
- All charts are custom-painted for better performance
- The UI is fully responsive using ScreenUtil
- Colors follow the app's theme (AppColors)
- RTL (Right-to-Left) support is built-in for Arabic text
