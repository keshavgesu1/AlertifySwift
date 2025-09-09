import SwiftUI

/// A customizable toast notification view
public struct ToastView: View {
    let message: String
    let image: Image?
    let backgroundColor: Color
    let textColor: Color
    let duration: Double
    let position: ToastPosition
    let touchOutsideToDismiss: Bool
    
    @State private var isVisible = false
    @State private var offset: CGFloat = 0
    
    public enum ToastPosition {
        case top
        case bottom
        case center
    }
    
    public init(
        message: String,
        image: Image? = nil,
        backgroundColor: Color = .black,
        textColor: Color = .white,
        duration: Double = 3.0,
        position: ToastPosition = .bottom,
        touchOutsideToDismiss: Bool = true
    ) {
        self.message = message
        self.image = image
        self.backgroundColor = backgroundColor
        self.textColor = textColor
        self.duration = duration
        self.position = position
        self.touchOutsideToDismiss = touchOutsideToDismiss
    }
    
    public var body: some View {
        HStack(spacing: 12) {
            if let image = image {
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)
                    .foregroundColor(textColor)
            }
            
            Text(message)
                .foregroundColor(textColor)
                .font(.body)
                .multilineTextAlignment(.leading)
                .accessibilityLabel("Toast notification: \(message)")
                .accessibilityHint("This is a \(position == .top ? "top" : position == .center ? "center" : "bottom") positioned toast message")
            
            Spacer(minLength: 0)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(backgroundColor)
                .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)
        )
        .offset(y: offset)
        .opacity(isVisible ? 1 : 0)
        .scaleEffect(isVisible ? 1 : 0.8)
        .onTapGesture {
            if touchOutsideToDismiss {
                withAnimation(.easeInOut(duration: 0.3)) {
                    isVisible = false
                    offset = position == .top ? -100 : 100
                }
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                isVisible = true
                offset = 0
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
                withAnimation(.easeInOut(duration: 0.3)) {
                    isVisible = false
                    offset = position == .top ? -100 : 100
                }
            }
        }
    }
}

// MARK: - Toast Presets
public extension ToastView {
    static func success(_ message: String, image: Image? = Image(systemName: "checkmark.circle.fill"), touchOutsideToDismiss: Bool = true) -> ToastView {
        ToastView(
            message: message,
            image: image,
            backgroundColor: Color.green,
            textColor: .white,
            touchOutsideToDismiss: touchOutsideToDismiss
        )
    }
    
    static func error(_ message: String, image: Image? = Image(systemName: "xmark.circle.fill"), touchOutsideToDismiss: Bool = true) -> ToastView {
        ToastView(
            message: message,
            image: image,
            backgroundColor: .red,
            textColor: .white,
            touchOutsideToDismiss: touchOutsideToDismiss
        )
    }
    
    static func warning(_ message: String, image: Image? = Image(systemName: "exclamationmark.triangle.fill"), touchOutsideToDismiss: Bool = true) -> ToastView {
        ToastView(
            message: message,
            image: image,
            backgroundColor: .orange,
            textColor: .white,
            touchOutsideToDismiss: touchOutsideToDismiss
        )
    }
    
    static func info(_ message: String, image: Image? = Image(systemName: "info.circle.fill"), touchOutsideToDismiss: Bool = true) -> ToastView {
        ToastView(
            message: message,
            image: image,
            backgroundColor: .blue,
            textColor: .white,
            touchOutsideToDismiss: touchOutsideToDismiss
        )
    }
    
    // MARK: - Factory Methods for MyUI
    static func create(type: ToastType, message: String, duration: Double = 3.0, touchOutsideToDismiss: Bool = true) -> ToastView {
        switch type {
        case .success:
            return ToastView.success(message, touchOutsideToDismiss: touchOutsideToDismiss)
        case .error:
            return ToastView.error(message, touchOutsideToDismiss: touchOutsideToDismiss)
        case .warning:
            return ToastView.warning(message, touchOutsideToDismiss: touchOutsideToDismiss)
        case .info:
            return ToastView.info(message, touchOutsideToDismiss: touchOutsideToDismiss)
        case .custom(let backgroundColor, let textColor, let image):
            return ToastView(
                message: message,
                image: image,
                backgroundColor: backgroundColor,
                textColor: textColor,
                duration: duration,
                touchOutsideToDismiss: touchOutsideToDismiss
            )
        }
    }
}

// MARK: - Preview
struct ToastView_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 20) {
            ToastView.success("Success! Your changes have been saved.")
            ToastView.error("Error! Something went wrong.")
            ToastView.warning("Warning! Please check your input.")
            ToastView.info("Info: This is an informational message.")
        }
        .padding()
    }
}
