import SwiftUI

/// Different types of loading animations available
public enum LoaderType: CaseIterable {
    case spinningCircle
    case pulsatingDots
    case rotatingSquares
    case bouncingBars
    case waveDots
    case gradientSpinner
    
    public var displayName: String {
        switch self {
        case .spinningCircle:
            return "Spinning Circle"
        case .pulsatingDots:
            return "Pulsating Dots"
        case .rotatingSquares:
            return "Rotating Squares"
        case .bouncingBars:
            return "Bouncing Bars"
        case .waveDots:
            return "Wave Dots"
        case .gradientSpinner:
            return "Gradient Spinner"
        }
    }
}
