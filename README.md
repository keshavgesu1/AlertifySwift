# AlertifySwift 🚀

A comprehensive SwiftUI library providing beautiful, customizable UI components including animated loaders, toast notifications, banner alerts, custom dialogs, and multi-language localization support.

## Features

- 🎨 **6 Animated Loader Types** - Spinning circle, pulsating dots, rotating squares, bouncing bars, wave dots, and gradient spinner
- 🍞 **Toast Notifications** - Success, error, warning, and info toasts with smooth animations
- 🏷️ **Banner Alerts** - Prominent banner notifications for important messages
- 💬 **Custom Alerts** - Confirmation, destructive, success, and error dialogs
- 🌍 **Multi-Language Support** - English, French, Spanish, German, Russian localization
- 🎯 **Easy Integration** - Simple View extensions for one-line implementation
- 🎨 **Highly Customizable** - Colors, sizes, animations, and positioning options
- 📱 **iOS & macOS Support** - iOS 15.0+ support

## Installation

### Swift Package Manager

Add this to your `Package.swift` file:

```swift
dependencies: [
    .package(url: "https://github.com/keshavgesu1/AlertifySwift.git", from: "1.0.0")
]
```

Or add it through Xcode:
1. File → Add Package Dependencies
2. Enter the repository URL
3. Select the version and add to your target

## Quick Start

### 🚀 One-Line Usage (Recommended)

```swift
import AlertifySwift

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            Button("Show Success Toast") {
                MyUI.showSuccessToast("Profile updated 🎉")
            }
            
            Button("Show Error Banner") {
                MyUI.showErrorBanner(title: "Error", message: "Something went wrong!")
            }
            
            Button("Show Confirmation Alert") {
                MyUI.showConfirmationAlert(
                    title: "Delete Item",
                    message: "Are you sure?"
                ) {
                    print("Confirmed!")
                }
            }
            
            Button("Show Loader") {
                MyUI.showLoader(type: .spinningCircle, colors: [.blue, .purple])
                
                // Auto-hide after 3 seconds
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                    MyUI.hideLoader()
                }
            }
            
            // 🌍 Localization Examples
            Button("Set French") {
                MyUI.setLanguage(.french)
            }
            
            Button("Localized Success Toast") {
                MyUI.showSuccessToastLocalized()
            }
        }
    }
}

// Add MyUI overlay to your root view
@main
struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .withMyUI() // This enables global UI components
        }
    }
}
```

### 🎨 Traditional Usage (For More Control)

```swift
import AlertifySwift

struct ContentView: View {
    @State private var showAlert = false
    
    var body: some View {
        VStack(spacing: 20) {
            // Show a loader
            LoaderView(type: .spinningCircle, colors: [.blue, .purple], size: 50)
            
            Button("Show Success Toast") {
                // Toast will be shown using extension
            }
            .showSuccessToast("Operation completed!")
            
            Button("Show Confirmation Alert") {
                showAlert = true
            }
            .showConfirmationAlert(
                title: "Delete Item",
                message: "Are you sure?",
                isPresented: $showAlert
            )
        }
    }
}
```

## MyUI Global Manager

The easiest way to use Swift_Loader is through the `MyUI` global manager. Just add `.withMyUI()` to your root view and you're ready to go!

### Toast Notifications

```swift
// Simple one-line toasts
MyUI.showSuccessToast("Profile updated 🎉")
MyUI.showErrorToast("Something went wrong!")
MyUI.showWarningToast("Please check your input")
MyUI.showInfoToast("This is informational")

// Touch dismiss control
MyUI.showSuccessToast("Tap to dismiss!", touchOutsideToDismiss: true)
MyUI.showErrorToast("Cannot dismiss by tapping", touchOutsideToDismiss: false)

// Custom toast
MyUI.showToast("Custom message", type: .custom(backgroundColor: .purple, textColor: .white, image: Image(systemName: "star.fill")))
```

### Banner Notifications

```swift
// Banner notifications
MyUI.showSuccessBanner(title: "Success!", message: "Your changes have been saved.")
MyUI.showErrorBanner(title: "Error", message: "Something went wrong. Please try again.")
MyUI.showWarningBanner(title: "Warning", message: "Please check your input before proceeding.")
MyUI.showInfoBanner(title: "Info", message: "This is an informational banner.")

// Touch dismiss control
MyUI.showSuccessBanner(title: "Tap to dismiss", message: "This banner can be dismissed by tapping", touchOutsideToDismiss: true)
MyUI.showErrorBanner(title: "Important", message: "This banner cannot be dismissed by tapping", touchOutsideToDismiss: false)
```

### Custom Alerts

```swift
// Confirmation alert
MyUI.showConfirmationAlert(
    title: "Delete Item",
    message: "Are you sure you want to delete this item?"
) {
    print("User confirmed deletion")
}

// Destructive alert
MyUI.showDestructiveAlert(
    title: "Delete Account",
    message: "This will permanently delete your account."
) {
    print("Account deleted")
}

// Simple alert
MyUI.showAlert(title: "Success!", message: "Operation completed successfully.")
```

### Loading States

```swift
// Show loader
MyUI.showLoader(type: .spinningCircle, colors: [.blue, .purple], size: 50)

// Hide loader
MyUI.hideLoader()

// Show different loader types
MyUI.showLoader(type: .pulsatingDots, colors: [.red, .orange, .yellow])
MyUI.showLoader(type: .gradientSpinner, colors: [.green, .blue, .purple, .pink])
```

### Touch Dismiss Control

All components support touch-outside-to-dismiss functionality:

```swift
// Dismissible by tapping (default)
MyUI.showSuccessToast("Tap to dismiss!", touchOutsideToDismiss: true)

// Non-dismissible by tapping
MyUI.showErrorToast("Cannot dismiss by tapping", touchOutsideToDismiss: false)

// Same for banners and alerts
MyUI.showSuccessBanner(title: "Dismissible", message: "Tap to dismiss", touchOutsideToDismiss: true)
MyUI.showErrorBanner(title: "Important", message: "Cannot dismiss by tapping", touchOutsideToDismiss: false)
```

**Touch Dismiss Behavior:**
- **Toasts**: Tap anywhere on the toast to dismiss (if enabled)
- **Banners**: Tap anywhere on the banner to dismiss (if enabled)
- **Alerts**: Tap outside the alert to dismiss (if enabled)
- **Loaders**: Tap anywhere on the overlay to dismiss (always enabled)

## 🌍 Localization Support

AlertifySwift includes comprehensive multi-language support with 5 languages and easy-to-use localization methods.

### Supported Languages

- 🇺🇸 **English** (en) - Default
- 🇫🇷 **French** (fr) - Français
- 🇪🇸 **Spanish** (es) - Español
- 🇩🇪 **German** (de) - Deutsch
- 🇷🇺 **Russian** (ru) - Русский

### Setting Language

```swift
// Set language for all AlertifySwift components
MyUI.setLanguage(.french)
MyUI.setLanguage(.spanish)
MyUI.setLanguage(.german)
MyUI.setLanguage(.russian)
MyUI.setLanguage(.english) // Back to English

// Get current language
let currentLanguage = MyUI.getCurrentLanguage()
print(currentLanguage.nativeName) // "Français", "Español", etc.
```

### Localized UI Components

Use pre-localized versions of all UI components:

```swift
// Localized toasts
MyUI.showSuccessToastLocalized()    // Shows localized success message
MyUI.showErrorToastLocalized()      // Shows localized error message
MyUI.showWarningToastLocalized()    // Shows localized warning message
MyUI.showInfoToastLocalized()       // Shows localized info message

// Localized banners
MyUI.showSuccessBannerLocalized()   // Shows localized success banner
MyUI.showErrorBannerLocalized()     // Shows localized error banner
MyUI.showWarningBannerLocalized()   // Shows localized warning banner
MyUI.showInfoBannerLocalized()      // Shows localized info banner

// Localized alerts
MyUI.showSuccessAlertLocalized()           // Shows localized success alert
MyUI.showConfirmationAlertLocalized {       // Shows localized confirmation alert
    print("User confirmed")
}
MyUI.showDestructiveAlertLocalized {        // Shows localized destructive alert
    print("User deleted")
}
```

### Custom Localized Strings

Access any localized string directly:

```swift
// Get localized strings
let successText = MyUI.localizedString("success")           // "Success!", "Succès!", "¡Éxito!", etc.
let errorText = MyUI.localizedString("error")               // "Error", "Erreur", "Error", etc.
let confirmText = MyUI.localizedString("confirm")           // "Confirm", "Confirmer", "Confirmar", etc.
let cancelText = MyUI.localizedString("cancel")             // "Cancel", "Annuler", "Cancelar", etc.

// Use in custom components
CustomAlertView(
    title: MyUI.localizedString("success"),
    message: MyUI.localizedString("success_operation_completed"),
    primaryButton: (MyUI.localizedString("ok"), {})
)
```

### Language Persistence

Language preferences are automatically saved and restored:

```swift
// Language is automatically saved to UserDefaults
MyUI.setLanguage(.french)

// App restart - language preference is restored
// No need to set language again
```

### Available Localized Strings

The library includes 50+ localized strings covering all UI components:

**Common Actions:**
- `ok`, `cancel`, `confirm`, `delete`, `yes`, `no`

**Success Messages:**
- `success`, `success_profile_updated`, `success_changes_saved`, `success_operation_completed`

**Error Messages:**
- `error`, `error_something_wrong`, `error_try_again`

**Warning Messages:**
- `warning`, `warning_check_input`, `warning_check_input_proceed`

**Info Messages:**
- `info`, `info_message`, `info_banner_message`, `info_process_finished`

**Confirmation Messages:**
- `confirm_delete_item`, `confirm_delete_message`, `confirm_delete_account`

**Toast Messages:**
- `toast_success`, `toast_error`, `toast_warning`, `toast_info`

### Language Picker Component

Include a beautiful language picker in your app:

```swift
import AlertifySwift

struct SettingsView: View {
    var body: some View {
        VStack {
            Text("Language Settings")
                .font(.title)
            
            LanguagePickerView() // Beautiful grid-based language selector
        }
    }
}
```

### Example: Multi-Language App

```swift
struct MultiLanguageApp: View {
    var body: some View {
        VStack(spacing: 20) {
            // Language selection buttons
            HStack {
                Button("🇺🇸") { MyUI.setLanguage(.english) }
                Button("🇫🇷") { MyUI.setLanguage(.french) }
                Button("🇪🇸") { MyUI.setLanguage(.spanish) }
                Button("🇩🇪") { MyUI.setLanguage(.german) }
                Button("🇷🇺") { MyUI.setLanguage(.russian) }
            }
            
            // Current language display
            Text("Current: \(MyUI.getCurrentLanguage().nativeName)")
                .font(.caption)
                .foregroundColor(.secondary)
            
            // Localized UI components
            Button("Show Localized Success") {
                MyUI.showSuccessToastLocalized()
            }
            
            Button("Show Localized Confirmation") {
                MyUI.showConfirmationAlertLocalized {
                    MyUI.showSuccessToastLocalized()
                }
            }
        }
    }
}
```

## Customization Options

AlertifySwift provides extensive customization options for all components. Here's a comprehensive guide to all available parameters:

### Loader Customization

#### Loader Types
```swift
enum LoaderType {
    case spinningCircle    // Classic spinning circle with gradient
    case pulsatingDots     // Three dots that pulse in sequence
    case rotatingSquares   // Four squares rotating around center
    case bouncingBars      // Five bars bouncing up and down
    case waveDots          // Six dots creating a wave effect
    case gradientSpinner   // Gradient circle with inner cutout
}
```

#### Loader Parameters
```swift
LoaderView(
    type: .spinningCircle,           // Loader animation style
    colors: [.blue, .purple, .pink], // Array of colors for gradient
    size: 50,                        // Size in points (width/height)
    animationSpeed: 1.0              // Animation speed multiplier (0.5-2.0)
)
```

**Available Colors:**
- Any SwiftUI `Color` (`.blue`, `.red`, `.green`, etc.)
- Custom colors: `Color(red: 0.2, green: 0.6, blue: 0.9)`
- System colors: `.primary`, `.secondary`, `.accentColor`
- Gradient arrays: `[.blue, .purple, .pink]` for smooth transitions

### Toast Customization

#### Toast Parameters
```swift
ToastView(
    message: "Your message here",           // Text content
    image: Image(systemName: "star.fill"), // Optional SF Symbol or custom image
    backgroundColor: .green,                // Background color
    textColor: .white,                     // Text color
    duration: 3.0,                         // Auto-dismiss duration (seconds)
    position: .bottom,                     // .top, .center, or .bottom
    touchOutsideToDismiss: true            // Enable/disable tap to dismiss
)
```

#### Toast Positions
```swift
enum ToastPosition {
    case top      // Appears at top of screen
    case center   // Appears in center of screen
    case bottom   // Appears at bottom of screen
}
```

#### Toast Presets
```swift
// Pre-configured styles
ToastView.success("Success message")           // Green background, checkmark icon
ToastView.error("Error message")               // Red background, X icon
ToastView.warning("Warning message")           // Orange background, warning icon
ToastView.info("Info message")                 // Blue background, info icon

// Custom preset
ToastView.create(
    type: .success,                    // .success, .error, .warning, .info
    message: "Custom message",
    duration: 4.0,                     // Custom duration
    touchOutsideToDismiss: false       // Custom dismiss behavior
)
```

### Banner Customization

#### Banner Parameters
```swift
BannerView(
    title: "Banner Title",                    // Main title text
    message: "Detailed message content",      // Subtitle/description
    image: Image(systemName: "info.circle"), // Optional icon
    backgroundColor: .blue,                   // Background color
    textColor: .white,                       // Text color
    duration: 4.0,                           // Auto-dismiss duration
    position: .top,                          // .top or .bottom
    touchOutsideToDismiss: true              // Enable/disable tap to dismiss
)
```

#### Banner Positions
```swift
enum BannerPosition {
    case top    // Appears at top of screen
    case bottom // Appears at bottom of screen
}
```

#### Banner Presets
```swift
// Pre-configured styles
BannerView.success(title: "Success", message: "Operation completed")
BannerView.error(title: "Error", message: "Something went wrong")
BannerView.warning(title: "Warning", message: "Please check your input")
BannerView.info(title: "Info", message: "Additional information")

// Custom preset
BannerView.create(
    type: .success,                    // .success, .error, .warning, .info
    title: "Custom Title",
    message: "Custom message",
    duration: 5.0,                     // Custom duration
    touchOutsideToDismiss: false       // Custom dismiss behavior
)
```

### Alert Customization

#### Alert Parameters
```swift
CustomAlertView(
    title: "Alert Title",                     // Main title
    subtitle: "Optional subtitle text",       // Secondary text (optional)
    primaryButton: "Confirm",                 // Primary action button text
    secondaryButton: "Cancel",                // Secondary action button text (optional)
    backgroundColor: .white,                  // Alert background color
    foregroundColor: .primary,                // Text color
    primaryButtonColor: .blue,                // Primary button color
    secondaryButtonColor: .gray,              // Secondary button color
    cornerRadius: 16,                         // Corner radius
    shadowRadius: 20,                         // Shadow blur radius
    touchOutsideToDismiss: true,              // Enable/disable tap outside to dismiss
    onPrimaryAction: { /* action */ },        // Primary button callback
    onSecondaryAction: { /* action */ }       // Secondary button callback (optional)
)
```

#### Alert Presets
```swift
// Pre-configured styles
CustomAlertView.confirmation(
    title: "Confirm Action",
    message: "Are you sure you want to proceed?",
    onConfirm: { /* action */ }
)

CustomAlertView.destructive(
    title: "Delete Item",
    message: "This action cannot be undone.",
    onDelete: { /* action */ }
)

CustomAlertView.success(
    title: "Success!",
    message: "Your changes have been saved.",
    onDismiss: { /* action */ }
)

CustomAlertView.error(
    title: "Error",
    message: "Something went wrong. Please try again.",
    onDismiss: { /* action */ }
)

// Custom preset
CustomAlertView.create(
    type: .confirmation,              // .confirmation, .destructive, .success, .error
    title: "Custom Alert",
    message: "Custom message",
    touchOutsideToDismiss: false      // Custom dismiss behavior
) { /* primary action */ } { /* secondary action */ }
```

### Color Customization

#### System Colors
```swift
// SwiftUI system colors
.primary, .secondary, .accentColor
.red, .green, .blue, .orange, .yellow, .purple, .pink
.black, .white, .gray
```

#### Custom Colors
```swift
// RGB values
Color(red: 0.2, green: 0.6, blue: 0.9)

// Hex colors (iOS 14+)
Color(hex: "#FF6B6B")

// HSB values
Color(hue: 0.6, saturation: 0.8, brightness: 0.9)

// Opacity variations
Color.blue.opacity(0.8)
```

#### Gradient Colors
```swift
// For loaders and backgrounds
[.blue, .purple, .pink]           // Smooth gradient
[.red, .orange, .yellow]          // Warm gradient
[.green, .mint, .cyan]            // Cool gradient
[.purple, .indigo, .blue]         // Deep gradient
```

### Animation Customization

#### Animation Types
```swift
// Built-in animations
.spring(response: 0.6, dampingFraction: 0.8)  // Bouncy spring
.easeInOut(duration: 0.3)                     // Smooth ease
.easeOut(duration: 0.4)                       // Quick start, slow end
.linear(duration: 0.5)                        // Constant speed
```

#### Custom Animations
```swift
// Custom spring animation
withAnimation(.spring(response: 0.8, dampingFraction: 0.6, blendDuration: 0.2)) {
    // Animation code
}

// Custom timing curve
withAnimation(.timingCurve(0.25, 0.1, 0.25, 1.0, duration: 0.5)) {
    // Animation code
}
```

### Size Customization

#### Loader Sizes
```swift
// Small loaders
LoaderView(type: .spinningCircle, size: 20)   // 20x20 points

// Medium loaders (default)
LoaderView(type: .spinningCircle, size: 40)   // 40x40 points

// Large loaders
LoaderView(type: .spinningCircle, size: 80)   // 80x80 points

// Extra large loaders
LoaderView(type: .spinningCircle, size: 120)  // 120x120 points
```

#### Responsive Sizing
```swift
// Dynamic sizing based on screen
let loaderSize: CGFloat = UIScreen.main.bounds.width * 0.15
LoaderView(type: .spinningCircle, size: loaderSize)
```

### Duration Customization

#### Toast Durations
```swift
// Quick toasts
ToastView.success("Quick message", duration: 1.5)

// Standard toasts (default)
ToastView.success("Standard message", duration: 3.0)

// Long toasts
ToastView.success("Important message", duration: 6.0)

// Persistent toasts (no auto-dismiss)
ToastView.success("Persistent message", duration: 0)
```

#### Banner Durations
```swift
// Quick banners
BannerView.success(title: "Quick", message: "Message", duration: 2.0)

// Standard banners (default)
BannerView.success(title: "Standard", message: "Message", duration: 4.0)

// Long banners
BannerView.success(title: "Important", message: "Message", duration: 8.0)
```

### Accessibility Customization

#### Accessibility Labels
```swift
// Custom accessibility labels
ToastView.success("Success message")
    .accessibilityLabel("Success notification: Your changes have been saved")

BannerView.error(title: "Error", message: "Something went wrong")
    .accessibilityLabel("Error banner: Something went wrong")
```

#### Accessibility Hints
```swift
// Custom accessibility hints
CustomAlertView.confirmation(title: "Delete", message: "Are you sure?")
    .accessibilityHint("Double tap to confirm deletion")
```

### Dismiss Methods

```swift
// Dismiss specific components
MyUI.dismissToast()      // Dismiss current toast
MyUI.dismissBanner()     // Dismiss current banner
MyUI.dismissAlert()      // Dismiss current alert
MyUI.hideLoader()        // Hide current loader

// Dismiss all components
MyUI.dismissAll()        // Dismiss all visible components
```

## Loader Components

### LoaderView

Create animated loading indicators with multiple styles:

```swift
// Basic usage
LoaderView(type: .spinningCircle, colors: [.blue], size: 40)

// Advanced customization
LoaderView(
    type: .pulsatingDots,
    colors: [.red, .green, .blue],
    size: 60,
    animationSpeed: 1.5
)
```

**Available Types:**
- `.spinningCircle` - Classic spinning circle with gradient
- `.pulsatingDots` - Three dots that pulse in sequence
- `.rotatingSquares` - Four squares rotating around center
- `.bouncingBars` - Five bars bouncing up and down
- `.waveDots` - Six dots creating a wave effect
- `.gradientSpinner` - Gradient circle with inner cutout

### Loader Overlay

Show a loading overlay over any view:

```swift
myView.showLoader(
    type: .gradientSpinner,
    colors: [.purple, .pink],
    size: 50,
    backgroundColor: Color.black.opacity(0.3)
)
```

## Toast Notifications

### Basic Toast

```swift
// Using presets
myView.showSuccessToast("Success! Changes saved.")
myView.showErrorToast("Error! Something went wrong.")
myView.showWarningToast("Warning! Check your input.")
myView.showInfoToast("Info: This is informational.")

// Custom toast
let customToast = ToastView(
    message: "Custom message",
    image: Image(systemName: "star.fill"),
    backgroundColor: .purple,
    textColor: .white,
    duration: 5.0,
    position: .top
)
myView.showToast(customToast)
```

### Toast Presets

```swift
// Quick presets
ToastView.success("Success message")
ToastView.error("Error message")
ToastView.warning("Warning message")
ToastView.info("Info message")
```

## Banner Notifications

### Basic Banner

```swift
// Using presets
myView.showSuccessBanner(title: "Success!", message: "Operation completed.")
myView.showErrorBanner(title: "Error", message: "Something went wrong.")
myView.showWarningBanner(title: "Warning", message: "Please check input.")
myView.showInfoBanner(title: "Info", message: "Informational message.")

// Custom banner
let customBanner = BannerView(
    title: "Custom Title",
    message: "Custom message content",
    image: Image(systemName: "heart.fill"),
    backgroundColor: .purple,
    textColor: .white,
    duration: 4.0,
    position: .top
)
myView.showBanner(customBanner)
```

## Custom Alerts

### Basic Alert

```swift
@State private var showAlert = false

// Show confirmation alert
myView.showConfirmationAlert(
    title: "Delete Item",
    message: "Are you sure? This cannot be undone.",
    isPresented: $showAlert,
    confirmAction: { print("Confirmed") },
    cancelAction: { print("Cancelled") }
)

// Show destructive alert
myView.showDestructiveAlert(
    title: "Delete Account",
    message: "This will permanently delete your account.",
    isPresented: $showAlert,
    destructiveAction: { print("Deleted") }
)
```

### Alert Presets

```swift
// Quick presets
CustomAlertView.confirmation(
    title: "Confirm",
    message: "Are you sure?",
    confirmAction: { /* action */ },
    cancelAction: { /* action */ }
)

CustomAlertView.destructive(
    title: "Delete",
    message: "This cannot be undone.",
    destructiveAction: { /* action */ }
)

CustomAlertView.success(
    title: "Success!",
    message: "Operation completed."
)

CustomAlertView.error(
    title: "Error",
    message: "Something went wrong."
)
```

## Advanced Usage

### Customizing Colors and Animations

```swift
// Custom loader with multiple colors
LoaderView(
    type: .waveDots,
    colors: [.red, .orange, .yellow, .green, .blue, .purple],
    size: 80,
    animationSpeed: 0.8
)

// Custom toast with specific styling
ToastView(
    message: "Custom styled message",
    image: Image(systemName: "star.fill"),
    backgroundColor: LinearGradient(
        gradient: Gradient(colors: [.purple, .pink]),
        startPoint: .leading,
        endPoint: .trailing
    ),
    textColor: .white,
    duration: 4.0,
    position: .center
)
```

### Programmatic Control

```swift
struct MyView: View {
    @State private var showCustomAlert = false
    @State private var showLoader = false
    
    var body: some View {
        VStack {
            Button("Show Alert") {
                showCustomAlert = true
            }
            
            Button("Start Loading") {
                showLoader = true
                // Simulate async operation
                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                    showLoader = false
                }
            }
        }
        .showCustomAlert(
            CustomAlertView.success(
                title: "Success!",
                message: "Operation completed successfully."
            ),
            isPresented: $showCustomAlert
        )
        .showLoader(
            type: .gradientSpinner,
            colors: [.blue, .purple, .pink]
        )
        .opacity(showLoader ? 0.3 : 1.0)
        .disabled(showLoader)
    }
}
```

## Requirements

- iOS 15.0+
- macOS 12.0+
- Swift 5.9+

## Demo

Run the included demo to see all components in action, including the new localization features:

```swift
import AlertifySwift

struct ContentView: View {
    var body: some View {
        SwiftLoaderDemo()
    }
}
```

The demo includes:
- 🎨 All 6 loader types with different colors and animations
- 🍞 Toast notifications with various styles and positions
- 🏷️ Banner alerts with different types and durations
- 💬 Custom alerts including confirmation and destructive dialogs
- 🌍 **NEW**: Language selection buttons (English, French, Spanish, German, Russian)
- 🌍 **NEW**: Localized UI components that change based on selected language
- 🌍 **NEW**: Real-time language switching with immediate UI updates

### Demo Features

**Localization Demo:**
- Language selection buttons for all 5 supported languages
- Current language display showing native language name
- Localized success toasts, error banners, and confirmation alerts
- Real-time language switching - change language and see immediate effects

**Interactive Testing:**
- Tap-to-dismiss functionality for all components
- Auto-dismiss timers with customizable durations
- Touch outside to dismiss for alerts and loaders
- Programmatic control of all UI components

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🌍 Localization Quick Reference

### Supported Languages
```swift
AlertifyLanguage.english   // 🇺🇸 English (default)
AlertifyLanguage.french   // 🇫🇷 Français
AlertifyLanguage.spanish  // 🇪🇸 Español
AlertifyLanguage.german   // 🇩🇪 Deutsch
AlertifyLanguage.russian  // 🇷🇺 Русский
```

### Quick Setup
```swift
// 1. Set language
MyUI.setLanguage(.french)

// 2. Use localized components
MyUI.showSuccessToastLocalized()
MyUI.showConfirmationAlertLocalized { /* action */ }

// 3. Access localized strings
let text = MyUI.localizedString("success") // "Succès!"
```

### Language Picker
```swift
LanguagePickerView() // Beautiful grid-based selector
```

## Support

If you find this library helpful, please consider giving it a ⭐ on GitHub!

### 🌍 Localization Support

For questions about localization or to request additional languages, please open an issue with the `localization` label.
