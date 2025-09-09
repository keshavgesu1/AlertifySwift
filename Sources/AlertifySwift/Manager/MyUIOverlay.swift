import SwiftUI

/// Global overlay view that should be added to your app's root view
public struct MyUIOverlay: View {
    @StateObject private var myUI = MyUI.shared
    
    public init() {}
    
    public var body: some View {
        ZStack {
            // Toast overlay
            if let toast = myUI.currentToast {
                VStack {
                    Spacer()
                    toast
                        .padding(.horizontal, 20)
                        .padding(.bottom, 50)
                        .transition(.asymmetric(
                            insertion: .move(edge: .bottom).combined(with: .opacity),
                            removal: .move(edge: .bottom).combined(with: .opacity)
                        ))
                }
                .zIndex(1000)
            }
            
            // Banner overlay
            if let banner = myUI.currentBanner {
                VStack {
                    banner
                        .padding(.horizontal, 20)
                        .padding(.top, 50)
                    Spacer()
                }
                .transition(.asymmetric(
                    insertion: .move(edge: .top).combined(with: .opacity),
                    removal: .move(edge: .top).combined(with: .opacity)
                ))
                .zIndex(1000)
            }
            
            // Alert overlay
            if let alert = myUI.currentAlert {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .onTapGesture {
                        // Only dismiss if touchOutsideToDismiss is true
                        // This will be handled by the alert itself
                    }
                
                alert
                    .padding(.horizontal, 40)
                    .transition(.scale.combined(with: .opacity))
                    .zIndex(1001)
            }
            
            // Loader overlay
            if myUI.showLoader {
                Color.black.opacity(0.3)
                    .ignoresSafeArea()
                    .onTapGesture {
                        // Loader can be dismissed by tapping outside
                        MyUI.hideLoader()
                    }
                
                LoaderView(
                    type: myUI.loaderType,
                    colors: myUI.loaderColors,
                    size: myUI.loaderSize
                )
                .transition(.opacity)
                .zIndex(1002)
            }
        }
        .animation(.easeInOut(duration: 0.3), value: myUI.showLoader)
    }
}

// MARK: - App Integration Helper
public extension View {
    /// Add MyUI overlay to any view - call this on your root view
    func withMyUI() -> some View {
        ZStack {
            self
            MyUIOverlay()
        }
    }
}
