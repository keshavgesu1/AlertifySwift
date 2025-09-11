import SwiftUI

/// Global UI manager for easy one-line usage
public class MyUI: ObservableObject {
    public static let shared = MyUI()
    
    @Published var currentToast: ToastView?
    @Published var currentBanner: BannerView?
    @Published var currentAlert: CustomAlertView?
    @Published var showLoader = false
    @Published var loaderType: LoaderType = .spinningCircle
    @Published var loaderColors: [Color] = [.blue]
    @Published var loaderSize: CGFloat = 40
    
    // Localization support
    public let localization = LocalizationManager.shared
    
    private init() {}
    
    // MARK: - Toast Methods
    public static func showToast(_ message: String, type: ToastType = .info, duration: Double = 3.0, touchOutsideToDismiss: Bool = true) {
        let toast = ToastView.create(type: type, message: message, duration: duration, touchOutsideToDismiss: touchOutsideToDismiss)
        shared.currentToast = toast
        
        // Auto-dismiss
        DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
            shared.currentToast = nil
        }
    }
    
    public static func showSuccessToast(_ message: String, duration: Double = 3.0, touchOutsideToDismiss: Bool = true) {
        showToast(message, type: .success, duration: duration, touchOutsideToDismiss: touchOutsideToDismiss)
    }
    
    public static func showErrorToast(_ message: String, duration: Double = 3.0, touchOutsideToDismiss: Bool = true) {
        showToast(message, type: .error, duration: duration, touchOutsideToDismiss: touchOutsideToDismiss)
    }
    
    public static func showWarningToast(_ message: String, duration: Double = 3.0, touchOutsideToDismiss: Bool = true) {
        showToast(message, type: .warning, duration: duration, touchOutsideToDismiss: touchOutsideToDismiss)
    }
    
    public static func showInfoToast(_ message: String, duration: Double = 3.0, touchOutsideToDismiss: Bool = true) {
        showToast(message, type: .info, duration: duration, touchOutsideToDismiss: touchOutsideToDismiss)
    }
    
    // MARK: - Banner Methods
    public static func showBanner(title: String, message: String, type: BannerType = .info, duration: Double = 4.0, touchOutsideToDismiss: Bool = true) {
        let banner = BannerView.create(type: type, title: title, message: message, duration: duration, touchOutsideToDismiss: touchOutsideToDismiss)
        shared.currentBanner = banner
        
        // Auto-dismiss
        DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
            shared.currentBanner = nil
        }
    }
    
    public static func showSuccessBanner(title: String, message: String, duration: Double = 4.0, touchOutsideToDismiss: Bool = true) {
        showBanner(title: title, message: message, type: .success, duration: duration, touchOutsideToDismiss: touchOutsideToDismiss)
    }
    
    public static func showErrorBanner(title: String, message: String, duration: Double = 4.0, touchOutsideToDismiss: Bool = true) {
        showBanner(title: title, message: message, type: .error, duration: duration, touchOutsideToDismiss: touchOutsideToDismiss)
    }
    
    public static func showWarningBanner(title: String, message: String, duration: Double = 4.0, touchOutsideToDismiss: Bool = true) {
        showBanner(title: title, message: message, type: .warning, duration: duration, touchOutsideToDismiss: touchOutsideToDismiss)
    }
    
    public static func showInfoBanner(title: String, message: String, duration: Double = 4.0, touchOutsideToDismiss: Bool = true) {
        showBanner(title: title, message: message, type: .info, duration: duration, touchOutsideToDismiss: touchOutsideToDismiss)
    }
    
    // MARK: - Alert Methods
    public static func showAlert(title: String, message: String, type: AlertType = .info, primaryAction: @escaping () -> Void = {}) {
        let alert = CustomAlertView.create(type: type, title: title, message: message, primaryAction: {
            primaryAction()
            shared.currentAlert = nil
        })
        shared.currentAlert = alert
    }
    
    public static func showConfirmationAlert(title: String, message: String, confirmAction: @escaping () -> Void, cancelAction: @escaping () -> Void = {}) {
        let alert = CustomAlertView.confirmation(
            title: title,
            message: message,
            confirmAction: {
                confirmAction()
                shared.currentAlert = nil
            },
            cancelAction: {
                cancelAction()
                shared.currentAlert = nil
            }
        )
        shared.currentAlert = alert
    }
    
    public static func showDestructiveAlert(title: String, message: String, destructiveAction: @escaping () -> Void, cancelAction: @escaping () -> Void = {}) {
        let alert = CustomAlertView.destructive(
            title: title,
            message: message,
            destructiveAction: {
                destructiveAction()
                shared.currentAlert = nil
            },
            cancelAction: {
                cancelAction()
                shared.currentAlert = nil
            }
        )
        shared.currentAlert = alert
    }
    
    // MARK: - Loader Methods
    public static func showLoader(type: LoaderType = .spinningCircle, colors: [Color] = [.blue], size: CGFloat = 40) {
        shared.loaderType = type
        shared.loaderColors = colors
        shared.loaderSize = size
        shared.showLoader = true
    }
    
    public static func hideLoader() {
        shared.showLoader = false
    }
    
    // MARK: - Dismiss Methods
    public static func dismissToast() {
        shared.currentToast = nil
    }
    
    public static func dismissBanner() {
        shared.currentBanner = nil
    }
    
    public static func dismissAlert() {
        shared.currentAlert = nil
    }
    
    public static func dismissAll() {
        shared.currentToast = nil
        shared.currentBanner = nil
        shared.currentAlert = nil
        shared.showLoader = false
    }
    
    // MARK: - Localization Methods
    /// Set the language for AlertifySwift
    public static func setLanguage(_ language: AlertifyLanguage) {
        shared.localization.setLanguage(language)
    }
    
    /// Get current language
    public static func getCurrentLanguage() -> AlertifyLanguage {
        return shared.localization.currentLanguage
    }
    
    /// Get localized string
    public static func localizedString(_ key: String) -> String {
        return shared.localization.string(key)
    }
    
    // MARK: - Localized Toast Methods
    public static func showSuccessToastLocalized(duration: Double = 3.0, touchOutsideToDismiss: Bool = true) {
        showSuccessToast(shared.localization.string("toast_success"), duration: duration, touchOutsideToDismiss: touchOutsideToDismiss)
    }
    
    public static func showErrorToastLocalized(duration: Double = 3.0, touchOutsideToDismiss: Bool = true) {
        showErrorToast(shared.localization.string("toast_error"), duration: duration, touchOutsideToDismiss: touchOutsideToDismiss)
    }
    
    public static func showWarningToastLocalized(duration: Double = 3.0, touchOutsideToDismiss: Bool = true) {
        showWarningToast(shared.localization.string("toast_warning"), duration: duration, touchOutsideToDismiss: touchOutsideToDismiss)
    }
    
    public static func showInfoToastLocalized(duration: Double = 3.0, touchOutsideToDismiss: Bool = true) {
        showInfoToast(shared.localization.string("toast_info"), duration: duration, touchOutsideToDismiss: touchOutsideToDismiss)
    }
    
    // MARK: - Localized Banner Methods
    public static func showSuccessBannerLocalized(duration: Double = 4.0, touchOutsideToDismiss: Bool = true) {
        showSuccessBanner(
            title: shared.localization.string("success"),
            message: shared.localization.string("success_changes_saved"),
            duration: duration,
            touchOutsideToDismiss: touchOutsideToDismiss
        )
    }
    
    public static func showErrorBannerLocalized(duration: Double = 4.0, touchOutsideToDismiss: Bool = true) {
        showErrorBanner(
            title: shared.localization.string("error"),
            message: shared.localization.string("error_try_again"),
            duration: duration,
            touchOutsideToDismiss: touchOutsideToDismiss
        )
    }
    
    public static func showWarningBannerLocalized(duration: Double = 4.0, touchOutsideToDismiss: Bool = true) {
        showWarningBanner(
            title: shared.localization.string("warning"),
            message: shared.localization.string("warning_check_input_proceed"),
            duration: duration,
            touchOutsideToDismiss: touchOutsideToDismiss
        )
    }
    
    public static func showInfoBannerLocalized(duration: Double = 4.0, touchOutsideToDismiss: Bool = true) {
        showInfoBanner(
            title: shared.localization.string("info"),
            message: shared.localization.string("info_banner_message"),
            duration: duration,
            touchOutsideToDismiss: touchOutsideToDismiss
        )
    }
    
    // MARK: - Localized Alert Methods
    public static func showSuccessAlertLocalized() {
        showAlert(
            title: shared.localization.string("success"),
            message: shared.localization.string("success_operation_completed"),
            type: .success
        )
    }
    
    public static func showConfirmationAlertLocalized(confirmAction: @escaping () -> Void, cancelAction: @escaping () -> Void = {}) {
        showConfirmationAlert(
            title: shared.localization.string("confirm_delete_item"),
            message: shared.localization.string("confirm_delete_message"),
            confirmAction: confirmAction,
            cancelAction: cancelAction
        )
    }
    
    public static func showDestructiveAlertLocalized(destructiveAction: @escaping () -> Void, cancelAction: @escaping () -> Void = {}) {
        showDestructiveAlert(
            title: shared.localization.string("confirm_delete_account"),
            message: shared.localization.string("confirm_delete_account_message"),
            destructiveAction: destructiveAction,
            cancelAction: cancelAction
        )
    }
    
    /// Show language picker as an alert
    public static func showLanguagePicker() {
        let alert = CustomAlertView(
            title: "Select Language",
            subtitle: "Choose your preferred language for AlertifySwift",
            primaryButton: ("Apply", {
                // Language is already applied when selected
                MyUI.dismissAlert()
            }),
            secondaryButton: ("Cancel", {
                MyUI.dismissAlert()
            })
        )
        shared.currentAlert = alert
    }
}

// MARK: - Type Enums
public enum ToastType {
    case success
    case error
    case warning
    case info
    case custom(backgroundColor: Color, textColor: Color, image: Image?)
}

public enum BannerType {
    case success
    case error
    case warning
    case info
    case custom(backgroundColor: Color, textColor: Color, image: Image?)
}

public enum AlertType {
    case success
    case error
    case warning
    case info
    case confirmation
    case destructive
}
