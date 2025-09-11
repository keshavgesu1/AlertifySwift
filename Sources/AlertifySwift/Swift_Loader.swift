import SwiftUI

// MARK: - Main Library Export
/// AlertifySwift - A comprehensive UI components library for SwiftUI
/// 
/// This library provides:
/// - Multiple animated loader types
/// - Toast notifications
/// - Banner notifications  
/// - Custom alert dialogs
/// - Easy-to-use View extensions
/// - Multi-language localization support (EN, FR, ES, DE, RU)
///
/// ## Quick Start
/// ```swift
/// import AlertifySwift
///
/// // Set language (optional, defaults to English)
/// MyUI.setLanguage(.french)
///
/// // Show a loader
/// myView.showLoader(type: .spinningCircle, colors: [.blue, .purple])
///
/// // Show a toast
/// myView.showSuccessToast("Operation completed!")
///
/// // Show localized alerts
/// MyUI.showSuccessAlertLocalized()
/// MyUI.showConfirmationAlertLocalized { print("Confirmed") }
/// ```

// All public components are automatically available when importing AlertifySwift

// MARK: - Quick Start Examples
/// 
/// ## One-Line Usage (Recommended)
/// ```swift
/// import AlertifySwift
/// 
/// // Add to your root view
/// ContentView()
///     .withMyUI()
/// 
/// // Set language (optional)
/// MyUI.setLanguage(.spanish)
/// 
/// // Then use anywhere in your app
/// MyUI.showSuccessToast("Profile updated 🎉")
/// MyUI.showErrorToast("Something went wrong!")
/// MyUI.showConfirmationAlert(title: "Delete Item", message: "Are you sure?") {
///     print("Confirmed")
/// }
/// 
/// // Or use localized versions
/// MyUI.showSuccessToastLocalized()
/// MyUI.showConfirmationAlertLocalized { print("Confirmed") }
/// MyUI.showLoader(type: .spinningCircle, colors: [.blue, .purple])
/// ```
/// 
/// ## Traditional Usage
/// ```swift
/// // For more control, use the individual components
/// LoaderView(type: .spinningCircle, colors: [.blue], size: 50)
/// ToastView.success("Success message")
/// BannerView.error(title: "Error", message: "Something went wrong")
/// CustomAlertView.confirmation(title: "Confirm", message: "Are you sure?") { }
/// ```

// MARK: - Demo/Example View
/// A simple demo view showing basic usage
public struct SwiftLoaderDemo: View {
    public init() {}
    
    public var body: some View {
        VStack(spacing: 20) {
            Text("Swift Loader Demo")
                .font(.title)
                .fontWeight(.bold)
            
            LoaderView(type: .spinningCircle, colors: [.blue, .purple], size: 50)
            
            Text("Check the README for usage examples")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
    }
}