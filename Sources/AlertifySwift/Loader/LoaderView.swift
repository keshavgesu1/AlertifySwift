import SwiftUI

/// A customizable loading view with multiple animation types
public struct LoaderView: View {
    let type: LoaderType
    let colors: [Color]
    let size: CGFloat
    let animationSpeed: Double
    
    @State private var isAnimating = false
    
    public init(
        type: LoaderType = .spinningCircle,
        colors: [Color] = [.blue],
        size: CGFloat = 40,
        animationSpeed: Double = 1.0
    ) {
        self.type = type
        self.colors = colors
        self.size = size
        self.animationSpeed = animationSpeed
    }
    
    public var body: some View {
        Group {
            switch type {
            case .spinningCircle:
                spinningCircleView
            case .pulsatingDots:
                pulsatingDotsView
            case .rotatingSquares:
                rotatingSquaresView
            case .bouncingBars:
                bouncingBarsView
            case .waveDots:
                waveDotsView
            case .gradientSpinner:
                gradientSpinnerView
            }
        }
        .frame(width: size, height: size)
        .onAppear {
            withAnimation(.linear(duration: animationSpeed).repeatForever(autoreverses: false)) {
                isAnimating = true
            }
        }
    }
    
    // MARK: - Spinning Circle
    private var spinningCircleView: some View {
        Circle()
            .trim(from: 0, to: 0.7)
            .stroke(
                LinearGradient(
                    gradient: Gradient(colors: colors),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ),
                style: StrokeStyle(lineWidth: size * 0.1, lineCap: .round)
            )
            .rotationEffect(.degrees(isAnimating ? 360 : 0))
    }
    
    // MARK: - Pulsating Dots
    private var pulsatingDotsView: some View {
        HStack(spacing: size * 0.15) {
            ForEach(0..<3, id: \.self) { index in
                Circle()
                    .fill(colors[index % colors.count])
                    .frame(width: size * 0.2, height: size * 0.2)
                    .scaleEffect(isAnimating ? 1.0 : 0.5)
                    .animation(
                        .easeInOut(duration: animationSpeed * 0.6)
                        .repeatForever(autoreverses: true)
                        .delay(Double(index) * 0.2),
                        value: isAnimating
                    )
            }
        }
    }
    
    // MARK: - Rotating Squares
    private var rotatingSquaresView: some View {
        ZStack {
            ForEach(0..<4, id: \.self) { index in
                RoundedRectangle(cornerRadius: size * 0.1)
                    .fill(colors[index % colors.count])
                    .frame(width: size * 0.3, height: size * 0.3)
                    .offset(
                        x: cos(Double(index) * .pi / 2) * size * 0.3,
                        y: sin(Double(index) * .pi / 2) * size * 0.3
                    )
                    .rotationEffect(.degrees(isAnimating ? 360 : 0))
                    .animation(
                        .linear(duration: animationSpeed).repeatForever(autoreverses: false),
                        value: isAnimating
                    )
            }
        }
    }
    
    // MARK: - Bouncing Bars
    private var bouncingBarsView: some View {
        HStack(spacing: size * 0.1) {
            ForEach(0..<5, id: \.self) { index in
                RoundedRectangle(cornerRadius: size * 0.05)
                    .fill(colors[index % colors.count])
                    .frame(width: size * 0.12, height: isAnimating ? size * 0.8 : size * 0.2)
                    .animation(
                        .easeInOut(duration: animationSpeed * 0.6)
                        .repeatForever(autoreverses: true)
                        .delay(Double(index) * 0.1),
                        value: isAnimating
                    )
            }
        }
    }
    
    // MARK: - Wave Dots
    private var waveDotsView: some View {
        HStack(spacing: size * 0.08) {
            ForEach(0..<6, id: \.self) { index in
                Circle()
                    .fill(colors[index % colors.count])
                    .frame(width: size * 0.15, height: size * 0.15)
                    .offset(y: isAnimating ? -size * 0.2 : size * 0.2)
                    .animation(
                        .easeInOut(duration: animationSpeed * 0.8)
                        .repeatForever(autoreverses: true)
                        .delay(Double(index) * 0.1),
                        value: isAnimating
                    )
            }
        }
    }
    
    // MARK: - Gradient Spinner
    private var gradientSpinnerView: some View {
        ZStack {
            Circle()
                .fill(
                    AngularGradient(
                        gradient: Gradient(colors: colors + [colors.first ?? .blue]),
                        center: .center,
                        startAngle: .degrees(0),
                        endAngle: .degrees(360)
                    )
                )
                .frame(width: size, height: size)
                .rotationEffect(.degrees(isAnimating ? 360 : 0))
            
            Circle()
                .fill(Color(.white))
                .frame(width: size * 0.6, height: size * 0.6)
        }
    }
}

// MARK: - Preview
struct LoaderView_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 30) {
            ForEach(LoaderType.allCases, id: \.self) { type in
                VStack {
                    Text(type.displayName)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    LoaderView(type: type, colors: [.blue, .purple, .pink], size: 50)
                }
            }
        }
        .padding()
    }
}
