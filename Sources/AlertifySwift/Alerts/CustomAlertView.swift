import SwiftUI

/// A customizable alert dialog view
public struct CustomAlertView: View {
    let title: String
    let subtitle: String
    let primaryButton: (title: String, action: () -> Void)
    let secondaryButton: (title: String, action: () -> Void)?
    let backgroundColor: Color
    let foregroundColor: Color
    let primaryButtonColor: Color
    let secondaryButtonColor: Color
    let cornerRadius: CGFloat
    let shadowRadius: CGFloat
    let touchOutsideToDismiss: Bool
    
    @State private var isVisible = false
    @State private var scale: CGFloat = 0.8
    
    public init(
        title: String,
        subtitle: String,
        primaryButton: (String, () -> Void),
        secondaryButton: (String, () -> Void)? = nil,
        backgroundColor: Color = .white,
        foregroundColor: Color = .black,
        primaryButtonColor: Color = .blue,
        secondaryButtonColor: Color = .gray,
        cornerRadius: CGFloat = 16,
        shadowRadius: CGFloat = 10,
        touchOutsideToDismiss: Bool = true
    ) {
        self.title = title
        self.subtitle = subtitle
        self.primaryButton = primaryButton
        self.secondaryButton = secondaryButton
        self.backgroundColor = backgroundColor
        self.foregroundColor = foregroundColor
        self.primaryButtonColor = primaryButtonColor
        self.secondaryButtonColor = secondaryButtonColor
        self.cornerRadius = cornerRadius
        self.shadowRadius = shadowRadius
        self.touchOutsideToDismiss = touchOutsideToDismiss
    }
    
    public var body: some View {
        VStack(spacing: 20) {
            // Title
            Text(title)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(foregroundColor)
                .multilineTextAlignment(.center)
            
            // Subtitle
            Text(subtitle)
                .font(.body)
                .foregroundColor(foregroundColor.opacity(0.8))
                .multilineTextAlignment(.center)
                .lineLimit(nil)
            
            // Buttons
            HStack(spacing: 12) {
                if let secondary = secondaryButton {
                    Button(action: secondary.action) {
                        Text(secondary.title)
                            .font(.headline)
                            .foregroundColor(foregroundColor)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(secondaryButtonColor.opacity(0.2))
                            )
                    }
                }
                
                Button(action: primaryButton.action) {
                    Text(primaryButton.title)
                        .font(.headline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(primaryButtonColor)
                        )
                }
            }
        }
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: cornerRadius)
                .fill(backgroundColor)
                .shadow(color: .black.opacity(0.2), radius: shadowRadius, x: 0, y: 5)
        )
        .scaleEffect(scale)
        .opacity(isVisible ? 1 : 0)
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                isVisible = true
                scale = 1.0
            }
        }
    }
}

// MARK: - Alert Presets
public extension CustomAlertView {
    static func confirmation(
        title: String,
        message: String,
        confirmTitle: String? = nil,
        cancelTitle: String? = nil,
        confirmAction: @escaping () -> Void,
        cancelAction: @escaping () -> Void = {}
    ) -> CustomAlertView {
        let localizedConfirmTitle = confirmTitle ?? LocalizationManager.shared.string("confirm")
        let localizedCancelTitle = cancelTitle ?? LocalizationManager.shared.string("cancel")
        
        return CustomAlertView(
            title: title,
            subtitle: message,
            primaryButton: (localizedConfirmTitle, confirmAction),
            secondaryButton: (localizedCancelTitle, cancelAction),
            primaryButtonColor: .blue
        )
    }
    
    static func destructive(
        title: String,
        message: String,
        destructiveTitle: String? = nil,
        cancelTitle: String? = nil,
        destructiveAction: @escaping () -> Void,
        cancelAction: @escaping () -> Void = {}
    ) -> CustomAlertView {
        let localizedDestructiveTitle = destructiveTitle ?? LocalizationManager.shared.string("delete")
        let localizedCancelTitle = cancelTitle ?? LocalizationManager.shared.string("cancel")
        
        return CustomAlertView(
            title: title,
            subtitle: message,
            primaryButton: (localizedDestructiveTitle, destructiveAction),
            secondaryButton: (localizedCancelTitle, cancelAction),
            primaryButtonColor: .red
        )
    }
    
    static func success(
        title: String,
        message: String,
        buttonTitle: String? = nil,
        action: @escaping () -> Void = {}
    ) -> CustomAlertView {
        let localizedButtonTitle = buttonTitle ?? LocalizationManager.shared.string("ok")
        
        return CustomAlertView(
            title: title,
            subtitle: message,
            primaryButton: (localizedButtonTitle, action),
            secondaryButton: nil,
            primaryButtonColor: .green
        )
    }
    
    static func error(
        title: String,
        message: String,
        buttonTitle: String? = nil,
        action: @escaping () -> Void = {}
    ) -> CustomAlertView {
        let localizedButtonTitle = buttonTitle ?? LocalizationManager.shared.string("ok")
        
        return CustomAlertView(
            title: title,
            subtitle: message,
            primaryButton: (localizedButtonTitle, action),
            secondaryButton: nil,
            primaryButtonColor: .red
        )
    }
    
    // MARK: - Factory Methods for MyUI
    static func create(type: AlertType, title: String, message: String, primaryAction: @escaping () -> Void = {}) -> CustomAlertView {
        switch type {
        case .success:
            return CustomAlertView.success(title: title, message: message, action: primaryAction)
        case .error:
            return CustomAlertView.error(title: title, message: message, action: primaryAction)
        case .warning:
            return CustomAlertView(
                title: title,
                subtitle: message,
                primaryButton: (LocalizationManager.shared.string("ok"), primaryAction),
                secondaryButton: nil,
                primaryButtonColor: .orange
            )
        case .info:
            return CustomAlertView(
                title: title,
                subtitle: message,
                primaryButton: (LocalizationManager.shared.string("ok"), primaryAction),
                secondaryButton: nil,
                primaryButtonColor: .blue
            )
        case .confirmation:
            return CustomAlertView.confirmation(
                title: title,
                message: message,
                confirmAction: primaryAction
            )
        case .destructive:
            return CustomAlertView.destructive(
                title: title,
                message: message,
                destructiveAction: primaryAction
            )
        }
    }
}

// MARK: - Preview
struct CustomAlertView_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 20) {
            CustomAlertView.confirmation(
                title: "Delete Item",
                message: "Are you sure you want to delete this item? This action cannot be undone.",
                confirmAction: { print("Confirmed") },
                cancelAction: { print("Cancelled") }
            )
            
            CustomAlertView.success(
                title: "Success!",
                message: "Your changes have been saved successfully."
            )
        }
        .padding()
    }
}
