# Design Document

## Overview

This design document outlines the comprehensive UI/UX update for the restaurant mobile app's presentation layer. The design follows Flutter best practices, Material Design 3 principles, and maintains consistency with the existing Kebar Restaurant branding. The UI will be built using the established DDD + feature-first architecture, leveraging existing theme systems and component patterns.

## Architecture

### Design System Foundation
The UI update builds upon the existing design system:
- **Theme System**: Utilizes `AppTheme`, `AppColors`, and `RestaurantThemeExtension`
- **Typography**: Google Fonts (Roboto/Outfit) with Material 3 text styles
- **Color Palette**: Kebar Restaurant brand colors (Primary Orange #FF6B35, Warm Yellow #FFC107, Deep Brown #5D4037)
- **Component Library**: Extends existing `AppButton` and `AppTextField` components

### Responsive Design Strategy
- **Screen Adaptation**: Uses `flutter_screenutil` for consistent sizing across devices
- **Layout Patterns**: Flexible layouts with proper constraints and overflow handling
- **Breakpoints**: Optimized for mobile-first with tablet considerations

### Navigation Architecture
- **Route Management**: Integrates with existing `go_router` configuration
- **Navigation Flow**: Maintains consistent navigation patterns with proper back navigation
- **Deep Linking**: Supports direct navigation to specific features

## Components and Interfaces

### 1. Menu Feature Components

#### MenuPage
- **Layout**: Vertical scrolling with sticky search bar and category filters
- **Sections**: 
  - Header with restaurant branding
  - Search bar with real-time filtering
  - Horizontal category chips
  - Grid/list view toggle
  - Food items grid/list
- **State Management**: Handles search queries, category filtering, and view mode

#### FoodCard Widget
```dart
class FoodCard extends StatelessWidget {
  final String name;
  final String description;
  final double price;
  final String? imageUrl;
  final String category;
  final bool isSpecial;
  final VoidCallback onTap;
  final VoidCallback onAddToCart;
}
```
- **Visual Design**: Card with rounded corners, shadow, image placeholder
- **Content**: Food image, name, price, category badge, special offer indicator
- **Actions**: Tap for details, quick add to cart button

#### FoodDetailPage
- **Layout**: Full-screen modal with hero animation from food image
- **Sections**:
  - Large food image with back button overlay
  - Food information (name, description, price, rating)
  - Customization options (size, extras, special requests)
  - Quantity selector
  - Add to cart button
- **Interactions**: Swipe to dismiss, quantity adjustment, customization selection

#### CategoryChips Widget
```dart
class CategoryChips extends StatelessWidget {
  final List<String> categories;
  final String selectedCategory;
  final Function(String) onCategorySelected;
}
```
- **Design**: Horizontal scrollable chips with restaurant theme colors
- **States**: Selected/unselected with smooth transitions
- **Categories**: All, Appetizers, Mains, Desserts, Beverages

#### SearchBar Widget
- **Design**: Rounded search field with search icon and clear button
- **Functionality**: Real-time search with debouncing
- **Integration**: Filters food items based on name and description

### 2. Table Reservation Components

#### TableReservationPage
- **Layout**: Grid view of available tables with status indicators
- **Header**: Date selector and party size filter
- **Table Display**: Visual table layout with availability status
- **Booking Flow**: Select table → choose time → confirm reservation

#### TableCard Widget
```dart
class TableCard extends StatelessWidget {
  final int tableNumber;
  final int capacity;
  final TableStatus status;
  final VoidCallback? onTap;
}
```
- **Visual States**: Available (green), Occupied (red), Reserved (orange)
- **Information**: Table number, capacity, current status
- **Interaction**: Tap to select for reservation

#### ReservationBottomSheet
- **Design**: Modal bottom sheet with rounded top corners
- **Content**:
  - Date picker with calendar view
  - Time slot selection grid
  - Party size selector
  - Special requests text field
  - Confirm reservation button
- **Validation**: Ensures valid date/time selection

### 3. Cart Feature Components

#### CartPage
- **Layout**: List of cart items with sticky summary footer
- **Empty State**: Illustration with call-to-action to browse menu
- **Actions**: Edit quantities, remove items, apply promo codes
- **Checkout Flow**: Review → payment → confirmation

#### CartItemTile Widget
```dart
class CartItemTile extends StatelessWidget {
  final CartItem item;
  final Function(int) onQuantityChanged;
  final VoidCallback onRemove;
}
```
- **Layout**: Horizontal tile with food image, details, quantity controls
- **Controls**: Quantity stepper, remove button, customization display
- **Price Calculation**: Shows individual and total price

#### CartSummary Widget
- **Design**: Card with breakdown of costs
- **Content**: Subtotal, tax, delivery fee, total
- **Promo Codes**: Input field with apply button
- **Checkout Button**: Prominent CTA button

### 4. Orders Feature Components

#### OrderHistoryPage
- **Layout**: Chronological list of orders with status indicators
- **Filtering**: By status (all, pending, completed, cancelled)
- **Grouping**: Orders grouped by date
- **Pull-to-Refresh**: Updates order status

#### OrderTile Widget
```dart
class OrderTile extends StatelessWidget {
  final Order order;
  final VoidCallback onTap;
}
```
- **Content**: Order number, date, status badge, total price, item count
- **Status Indicators**: Color-coded status with appropriate icons
- **Actions**: Tap for details, reorder button for completed orders

#### OrderDetailPage
- **Layout**: Full order breakdown with status timeline
- **Sections**:
  - Order status with progress indicator
  - Restaurant and table information
  - Itemized list of ordered items
  - Payment summary
  - Special instructions
- **Actions**: Cancel order (if applicable), contact restaurant

### 5. Invoice Feature Components

#### InvoicePage
- **Design**: Clean, printable layout with restaurant branding
- **Header**: Restaurant logo, contact info, invoice number, date
- **Content**: Table number, order details, itemized breakdown
- **Footer**: Payment method, total amount, thank you message

#### InvoiceTile Widget
```dart
class InvoiceTile extends StatelessWidget {
  final InvoiceItem item;
}
```
- **Layout**: Row with item name, quantity, unit price, total
- **Styling**: Clean typography with proper alignment

#### InvoiceHeader Widget
- **Content**: Restaurant branding, invoice metadata
- **Design**: Professional layout with consistent spacing

### 6. Profile Feature Components

#### ProfilePage
- **Layout**: Scrollable page with user info and settings sections
- **Sections**:
  - User avatar and basic info
  - Dining preferences
  - Favorites list
  - Notification settings
  - Account actions (logout, delete account)

#### PreferencesForm Widget
```dart
class PreferencesForm extends StatefulWidget {
  final UserPreferences preferences;
  final Function(UserPreferences) onSave;
}
```
- **Content**: Dietary restrictions, allergens, spice level preferences
- **Design**: Form with checkboxes, dropdowns, and text inputs

#### FavoritesList Widget
- **Layout**: Grid of favorite dishes with quick reorder options
- **Empty State**: Encouragement to explore menu and add favorites
- **Actions**: Remove from favorites, quick add to cart

#### NotificationToggle Widget
- **Design**: Switch tiles for different notification types
- **Categories**: Order updates, promotions, new menu items

## Data Models

### Mock Data Structures
```dart
class FoodItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String category;
  final String? imageUrl;
  final bool isSpecial;
  final double rating;
  final List<String> allergens;
}

class Table {
  final int number;
  final int capacity;
  final TableStatus status;
  final String? reservedBy;
  final DateTime? reservedUntil;
}

class CartItem {
  final FoodItem food;
  final int quantity;
  final List<String> customizations;
  final double totalPrice;
}

class Order {
  final String id;
  final DateTime orderDate;
  final OrderStatus status;
  final List<CartItem> items;
  final double totalAmount;
  final int? tableNumber;
  final String? specialInstructions;
}

class UserPreferences {
  final List<String> dietaryRestrictions;
  final List<String> allergens;
  final int spiceLevel;
  final bool notificationsEnabled;
}
```

## Error Handling

### User Experience Patterns
- **Loading States**: Shimmer effects for content loading
- **Empty States**: Friendly illustrations with actionable messages
- **Error States**: Clear error messages with retry options
- **Network Issues**: Offline indicators with cached content when possible

### Validation Patterns
- **Form Validation**: Real-time validation with clear error messages
- **Input Constraints**: Proper input limits and format validation
- **User Feedback**: Toast messages for successful actions

## Testing Strategy

### Widget Testing
- **Component Tests**: Individual widget functionality and rendering
- **Integration Tests**: Feature flow testing (menu browsing, cart management)
- **Visual Regression Tests**: Screenshot comparison for UI consistency

### Mock Data Strategy
- **Static Mock Data**: Predefined data sets for consistent testing
- **Dynamic Mock Data**: Generated data for edge case testing
- **State Simulation**: Mock different app states (loading, error, empty)

### Accessibility Testing
- **Screen Reader Support**: Semantic labels and navigation
- **Color Contrast**: WCAG compliance for text and background colors
- **Touch Targets**: Minimum 44px touch targets for interactive elements

## Performance Considerations

### Optimization Strategies
- **Image Handling**: Lazy loading with placeholder images
- **List Performance**: Efficient scrolling with proper item builders
- **Memory Management**: Proper disposal of controllers and listeners
- **Animation Performance**: 60fps animations with proper optimization

### Caching Strategy
- **Image Caching**: Cache food images for offline viewing
- **Data Persistence**: Store user preferences and cart state
- **Network Optimization**: Minimize API calls with smart caching

## Design Tokens

### Spacing System
```dart
class AppSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}
```

### Border Radius
```dart
class AppRadius {
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
}
```

### Elevation System
- **Level 1**: 2dp - Cards, buttons
- **Level 2**: 4dp - FAB, snackbar
- **Level 3**: 8dp - Navigation drawer, modal bottom sheet
- **Level 4**: 16dp - Modal dialogs

## Animation Guidelines

### Transition Types
- **Page Transitions**: Slide transitions for navigation
- **Modal Presentations**: Slide up from bottom for sheets
- **State Changes**: Fade transitions for content updates
- **Micro-interactions**: Scale and color transitions for buttons

### Duration Standards
- **Quick**: 150ms for micro-interactions
- **Standard**: 300ms for page transitions
- **Slow**: 500ms for complex animations

## Accessibility Guidelines

### Implementation Requirements
- **Semantic Labels**: All interactive elements have proper labels
- **Focus Management**: Logical focus order and visible focus indicators
- **Color Independence**: Information not conveyed by color alone
- **Text Scaling**: Support for system text scaling preferences
- **Voice Control**: Support for voice navigation commands