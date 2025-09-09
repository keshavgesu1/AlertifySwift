import SwiftUI

/// Theme system for MyUI components with dark mode support
public struct MyUITheme {
    public static let shared = MyUITheme()
    
    private init() {}
    
    // MARK: - Colors
    public struct Colors {
        // Success colors
        public static let success = Color.green
        public static let successDark = Color.green.opacity(0.8)
        
        // Error colors
        public static let error = Color.red
        public static let errorDark = Color.red.opacity(0.8)
        
        // Warning colors
        public static let warning = Color.orange
        public static let warningDark = Color.orange.opacity(0.8)
        
        // Info colors
        public static let info = Color.blue
        public static let infoDark = Color.blue.opacity(0.8)
        
        // Background colors
        public static let background = Color.primary.opacity(0.1)
        public static let secondaryBackground = Color.secondary.opacity(0.1)
        
        // Text colors
        public static let primaryText = Color.primary
        public static let secondaryText = Color.secondary
        
        // Adaptive colors that change with dark mode
        public static func adaptive(_ light: Color, _ dark: Color) -> Color {
            #if os(iOS)
            Color(UIColor { traitCollection in
                traitCollection.userInterfaceStyle == .dark ? UIColor(dark) : UIColor(light)
            })
            #else
            light // Fallback for non-iOS platforms
            #endif
        }
    }
    
    // MARK: - Typography
    public struct Typography {
        public static let title = Font.title2.weight(.bold)
        public static let headline = Font.headline.weight(.semibold)
        public static let body = Font.body
        public static let caption = Font.caption
    }
    
    // MARK: - Spacing
    public struct Spacing {
        public static let xs: CGFloat = 4
        public static let sm: CGFloat = 8
        public static let md: CGFloat = 16
        public static let lg: CGFloat = 24
        public static let xl: CGFloat = 32
    }
    
    // MARK: - Corner Radius
    public struct CornerRadius {
        public static let sm: CGFloat = 8
        public static let md: CGFloat = 12
        public static let lg: CGFloat = 16
        public static let xl: CGFloat = 20
    }
    
    // MARK: - Shadows
    public struct Shadows {
        public static let sm = Color.black.opacity(0.1)
        public static let md = Color.black.opacity(0.15)
        public static let lg = Color.black.opacity(0.2)
    }
}

// MARK: - Dark Mode Helper
public extension Color {
    /// Creates an adaptive color that changes with dark mode
    static func adaptive(_ light: Color, _ dark: Color) -> Color {
        MyUITheme.Colors.adaptive(light, dark)
    }
    
    /// Creates a color that works well in both light and dark modes
    static func myUISuccess() -> Color {
        .adaptive(.green, .green.opacity(0.8))
    }
    
    static func myUIError() -> Color {
        .adaptive(.red, .red.opacity(0.8))
    }
    
    static func myUIWarning() -> Color {
        .adaptive(.orange, .orange.opacity(0.8))
    }
    
    static func myUIInfo() -> Color {
        .adaptive(.blue, .blue.opacity(0.8))
    }
}
