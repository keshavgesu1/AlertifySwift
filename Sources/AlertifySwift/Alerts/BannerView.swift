import SwiftUI

/// A customizable banner notification view
public struct BannerView: View {
    let title: String
    let message: String
    let backgroundColor: Color
    let textColor: Color
    let image: Image?
    let duration: Double
    let position: BannerPosition
    let touchOutsideToDismiss: Bool
    
    @State private var isVisible = false
    @State private var offset: CGFloat = 0
    
    public enum BannerPosition {
        case top
        case bottom
    }
    
    public init(
        title: String,
        message: String,
        image: Image? = nil,
        backgroundColor: Color = .blue,
        textColor: Color = .white,
        duration: Double = 4.0,
        position: BannerPosition = .top,
        touchOutsideToDismiss: Bool = true
    ) {
        self.title = title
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
                    .frame(width: 24, height: 24)
                    .foregroundColor(textColor)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundColor(textColor)
                
                Text(message)
                    .font(.subheadline)
                    .foregroundColor(textColor.opacity(0.9))
                    .multilineTextAlignment(.leading)
            }
            
            Spacer()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(backgroundColor)
                .shadow(color: .black.opacity(0.15), radius: 6, x: 0, y: 3)
        )
        .offset(y: offset)
        .opacity(isVisible ? 1 : 0)
        .scaleEffect(isVisible ? 1 : 0.95)
        .onTapGesture {
            if touchOutsideToDismiss {
                withAnimation(.easeInOut(duration: 0.4)) {
                    isVisible = false
                    offset = position == .top ? -150 : 150
                }
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.7, dampingFraction: 0.8)) {
                isVisible = true
                offset = 0
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
                withAnimation(.easeInOut(duration: 0.4)) {
                    isVisible = false
                    offset = position == .top ? -150 : 150
                }
            }
        }
    }
}

// MARK: - Banner Presets
public extension BannerView {
    static func success(title: String, message: String, image: Image? = Image(systemName: "checkmark.circle.fill"), touchOutsideToDismiss: Bool = true) -> BannerView {
        BannerView(
            title: title,
            message: message,
            image: image,
            backgroundColor: .green,
            textColor: .white,
            touchOutsideToDismiss: touchOutsideToDismiss
        )
    }
    
    static func error(title: String, message: String, image: Image? = Image(systemName: "xmark.circle.fill"), touchOutsideToDismiss: Bool = true) -> BannerView {
        BannerView(
            title: title,
            message: message,
            image: image,
            backgroundColor: .red,
            textColor: .white,
            touchOutsideToDismiss: touchOutsideToDismiss
        )
    }
    
    static func warning(title: String, message: String, image: Image? = Image(systemName: "exclamationmark.triangle.fill"), touchOutsideToDismiss: Bool = true) -> BannerView {
        BannerView(
            title: title,
            message: message,
            image: image,
            backgroundColor: .orange,
            textColor: .white,
            touchOutsideToDismiss: touchOutsideToDismiss
        )
    }
    
    static func info(title: String, message: String, image: Image? = Image(systemName: "info.circle.fill"), touchOutsideToDismiss: Bool = true) -> BannerView {
        BannerView(
            title: title,
            message: message,
            image: image,
            backgroundColor: .blue,
            textColor: .white,
            touchOutsideToDismiss: touchOutsideToDismiss
        )
    }
    
    // MARK: - Factory Methods for MyUI
    static func create(type: BannerType, title: String, message: String, duration: Double = 4.0, touchOutsideToDismiss: Bool = true) -> BannerView {
        switch type {
        case .success:
            return BannerView.success(title: title, message: message, touchOutsideToDismiss: touchOutsideToDismiss)
        case .error:
            return BannerView.error(title: title, message: message, touchOutsideToDismiss: touchOutsideToDismiss)
        case .warning:
            return BannerView.warning(title: title, message: message, touchOutsideToDismiss: touchOutsideToDismiss)
        case .info:
            return BannerView.info(title: title, message: message, touchOutsideToDismiss: touchOutsideToDismiss)
        case .custom(let backgroundColor, let textColor, let image):
            return BannerView(
                title: title,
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
struct BannerView_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 20) {
            BannerView.success(
                title: "Success!",
                message: "Your changes have been saved successfully."
            )
            
            BannerView.error(
                title: "Error",
                message: "Something went wrong. Please try again."
            )
            
            BannerView.warning(
                title: "Warning",
                message: "Please check your input before proceeding."
            )
            
            BannerView.info(
                title: "Information",
                message: "This is an informational banner message."
            )
        }
        .padding()
    }
}
