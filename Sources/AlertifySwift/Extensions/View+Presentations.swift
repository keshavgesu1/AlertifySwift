import SwiftUI

// MARK: - Toast Presentation
public extension View {
    /// Shows a toast notification over the current view
    func showToast(
        _ toast: ToastView,
        position: ToastView.ToastPosition = .bottom,
        duration: Double = 3.0
    ) -> some View {
        ZStack {
            self
            
            VStack {
                if position == .top {
                    toast
                        .padding(.top, 50)
                        .padding(.horizontal, 20)
                    Spacer()
                } else if position == .center {
                    Spacer()
                    toast
                        .padding(.horizontal, 20)
                    Spacer()
                } else {
                    Spacer()
                    toast
                        .padding(.bottom, 50)
                        .padding(.horizontal, 20)
                }
            }
        }
    }
    
    /// Shows a success toast
    func showSuccessToast(
        _ message: String,
        position: ToastView.ToastPosition = .bottom,
        duration: Double = 3.0,
        touchOutsideToDismiss: Bool = true
    ) -> some View {
        showToast(
            .success(message, touchOutsideToDismiss: touchOutsideToDismiss),
            position: position,
            duration: duration
        )
    }
    
    /// Shows an error toast
    func showErrorToast(
        _ message: String,
        position: ToastView.ToastPosition = .bottom,
        duration: Double = 3.0,
        touchOutsideToDismiss: Bool = true
    ) -> some View {
        showToast(
            .error(message, touchOutsideToDismiss: touchOutsideToDismiss),
            position: position,
            duration: duration
        )
    }
    
    /// Shows a warning toast
    func showWarningToast(
        _ message: String,
        position: ToastView.ToastPosition = .bottom,
        duration: Double = 3.0,
        touchOutsideToDismiss: Bool = true
    ) -> some View {
        showToast(
            .warning(message, touchOutsideToDismiss: touchOutsideToDismiss),
            position: position,
            duration: duration
        )
    }
    
    /// Shows an info toast
    func showInfoToast(
        _ message: String,
        position: ToastView.ToastPosition = .bottom,
        duration: Double = 3.0,
        touchOutsideToDismiss: Bool = true
    ) -> some View {
        showToast(
            .info(message, touchOutsideToDismiss: touchOutsideToDismiss),
            position: position,
            duration: duration
        )
    }
}

// MARK: - Banner Presentation
public extension View {
    /// Shows a banner notification over the current view
    func showBanner(
        _ banner: BannerView,
        position: BannerView.BannerPosition = .top,
        duration: Double = 4.0
    ) -> some View {
        ZStack {
            self
            
            VStack {
                if position == .top {
                    banner
                        .padding(.top, 50)
                        .padding(.horizontal, 20)
                    Spacer()
                } else {
                    Spacer()
                    banner
                        .padding(.bottom, 50)
                        .padding(.horizontal, 20)
                }
            }
        }
    }
    
    /// Shows a success banner
    func showSuccessBanner(
        title: String,
        message: String,
        position: BannerView.BannerPosition = .top,
        duration: Double = 4.0,
        touchOutsideToDismiss: Bool = true
    ) -> some View {
        showBanner(
            .success(title: title, message: message, touchOutsideToDismiss: touchOutsideToDismiss),
            position: position,
            duration: duration
        )
    }
    
    /// Shows an error banner
    func showErrorBanner(
        title: String,
        message: String,
        position: BannerView.BannerPosition = .top,
        duration: Double = 4.0,
        touchOutsideToDismiss: Bool = true
    ) -> some View {
        showBanner(
            .error(title: title, message: message, touchOutsideToDismiss: touchOutsideToDismiss),
            position: position,
            duration: duration
        )
    }
    
    /// Shows a warning banner
    func showWarningBanner(
        title: String,
        message: String,
        position: BannerView.BannerPosition = .top,
        duration: Double = 4.0,
        touchOutsideToDismiss: Bool = true
    ) -> some View {
        showBanner(
            .warning(title: title, message: message, touchOutsideToDismiss: touchOutsideToDismiss),
            position: position,
            duration: duration
        )
    }
    
    /// Shows an info banner
    func showInfoBanner(
        title: String,
        message: String,
        position: BannerView.BannerPosition = .top,
        duration: Double = 4.0,
        touchOutsideToDismiss: Bool = true
    ) -> some View {
        showBanner(
            .info(title: title, message: message, touchOutsideToDismiss: touchOutsideToDismiss),
            position: position,
            duration: duration
        )
    }
}

// MARK: - Alert Presentation
public extension View {
    /// Shows a custom alert as an overlay
    func showCustomAlert(
        _ alert: CustomAlertView,
        isPresented: Binding<Bool>
    ) -> some View {
        ZStack {
            self
            
            if isPresented.wrappedValue {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            isPresented.wrappedValue = false
                        }
                    }
                
                alert
                    .padding(.horizontal, 40)
                    .transition(.scale.combined(with: .opacity))
            }
        }
        .animation(.easeInOut(duration: 0.3), value: isPresented.wrappedValue)
    }
    
    /// Shows a confirmation alert
    func showConfirmationAlert(
        title: String,
        message: String,
        isPresented: Binding<Bool>,
        confirmTitle: String = "Confirm",
        cancelTitle: String = "Cancel",
        confirmAction: @escaping () -> Void,
        cancelAction: @escaping () -> Void = {}
    ) -> some View {
        showCustomAlert(
            .confirmation(
                title: title,
                message: message,
                confirmTitle: confirmTitle,
                cancelTitle: cancelTitle,
                confirmAction: {
                    confirmAction()
                    isPresented.wrappedValue = false
                },
                cancelAction: {
                    cancelAction()
                    isPresented.wrappedValue = false
                }
            ),
            isPresented: isPresented
        )
    }
    
    /// Shows a destructive alert
    func showDestructiveAlert(
        title: String,
        message: String,
        isPresented: Binding<Bool>,
        destructiveTitle: String = "Delete",
        cancelTitle: String = "Cancel",
        destructiveAction: @escaping () -> Void,
        cancelAction: @escaping () -> Void = {}
    ) -> some View {
        showCustomAlert(
            .destructive(
                title: title,
                message: message,
                destructiveTitle: destructiveTitle,
                cancelTitle: cancelTitle,
                destructiveAction: {
                    destructiveAction()
                    isPresented.wrappedValue = false
                },
                cancelAction: {
                    cancelAction()
                    isPresented.wrappedValue = false
                }
            ),
            isPresented: isPresented
        )
    }
    
    /// Shows a success alert
    func showSuccessAlert(
        title: String,
        message: String,
        isPresented: Binding<Bool>,
        buttonTitle: String = "OK",
        action: @escaping () -> Void = {}
    ) -> some View {
        showCustomAlert(
            .success(
                title: title,
                message: message,
                buttonTitle: buttonTitle,
                action: {
                    action()
                    isPresented.wrappedValue = false
                }
            ),
            isPresented: isPresented
        )
    }
    
    /// Shows an error alert
    func showErrorAlert(
        title: String,
        message: String,
        isPresented: Binding<Bool>,
        buttonTitle: String = "OK",
        action: @escaping () -> Void = {}
    ) -> some View {
        showCustomAlert(
            .error(
                title: title,
                message: message,
                buttonTitle: buttonTitle,
                action: {
                    action()
                    isPresented.wrappedValue = false
                }
            ),
            isPresented: isPresented
        )
    }
}

// MARK: - Loader Presentation
public extension View {
    /// Shows a loading overlay over the current view
    func showLoader(
        type: LoaderType = .spinningCircle,
        colors: [Color] = [.blue],
        size: CGFloat = 40,
        backgroundColor: Color = Color.black.opacity(0.3)
    ) -> some View {
        ZStack {
            self
            
            backgroundColor
                .ignoresSafeArea()
            
            LoaderView(
                type: type,
                colors: colors,
                size: size
            )
        }
    }
}
