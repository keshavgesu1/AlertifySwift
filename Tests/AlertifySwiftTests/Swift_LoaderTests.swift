import XCTest
@testable import AlertifySwift

final class AlertifySwiftTests: XCTestCase {
    
    func testLoaderTypeCases() throws {
        // Test that all loader types are available
        let allTypes = LoaderType.allCases
        XCTAssertEqual(allTypes.count, 6)
        
        // Test display names
        XCTAssertEqual(LoaderType.spinningCircle.displayName, "Spinning Circle")
        XCTAssertEqual(LoaderType.pulsatingDots.displayName, "Pulsating Dots")
        XCTAssertEqual(LoaderType.rotatingSquares.displayName, "Rotating Squares")
        XCTAssertEqual(LoaderType.bouncingBars.displayName, "Bouncing Bars")
        XCTAssertEqual(LoaderType.waveDots.displayName, "Wave Dots")
        XCTAssertEqual(LoaderType.gradientSpinner.displayName, "Gradient Spinner")
    }
    
    func testLoaderViewInitialization() throws {
        // Test basic initialization
        let loader = LoaderView(type: .spinningCircle, colors: [.blue], size: 40)
        XCTAssertNotNil(loader)
        
        // Test with custom parameters
        let customLoader = LoaderView(
            type: .pulsatingDots,
            colors: [.red, .green, .blue],
            size: 60,
            animationSpeed: 1.5
        )
        XCTAssertNotNil(customLoader)
    }
    
    func testToastViewPresets() throws {
        // Test toast presets
        let successToast = ToastView.success("Success message")
        XCTAssertNotNil(successToast)
        
        let errorToast = ToastView.error("Error message")
        XCTAssertNotNil(errorToast)
        
        let warningToast = ToastView.warning("Warning message")
        XCTAssertNotNil(warningToast)
        
        let infoToast = ToastView.info("Info message")
        XCTAssertNotNil(infoToast)
    }
    
    func testBannerViewPresets() throws {
        // Test banner presets
        let successBanner = BannerView.success(title: "Success", message: "Success message")
        XCTAssertNotNil(successBanner)
        
        let errorBanner = BannerView.error(title: "Error", message: "Error message")
        XCTAssertNotNil(errorBanner)
        
        let warningBanner = BannerView.warning(title: "Warning", message: "Warning message")
        XCTAssertNotNil(warningBanner)
        
        let infoBanner = BannerView.info(title: "Info", message: "Info message")
        XCTAssertNotNil(infoBanner)
    }
    
    func testCustomAlertViewPresets() throws {
        // Test alert presets
        let confirmationAlert = CustomAlertView.confirmation(
            title: "Confirm",
            message: "Are you sure?",
            confirmAction: {},
            cancelAction: {}
        )
        XCTAssertNotNil(confirmationAlert)
        
        let destructiveAlert = CustomAlertView.destructive(
            title: "Delete",
            message: "This cannot be undone.",
            destructiveAction: {}
        )
        XCTAssertNotNil(destructiveAlert)
        
        let successAlert = CustomAlertView.success(
            title: "Success",
            message: "Operation completed."
        )
        XCTAssertNotNil(successAlert)
        
        let errorAlert = CustomAlertView.error(
            title: "Error",
            message: "Something went wrong."
        )
        XCTAssertNotNil(errorAlert)
    }
    
    func testToastViewInitialization() throws {
        // Test custom toast initialization
        let customToast = ToastView(
            message: "Custom message",
            image: nil,
            backgroundColor: .purple,
            textColor: .white,
            duration: 5.0,
            position: .top
        )
        XCTAssertNotNil(customToast)
    }
    
    func testBannerViewInitialization() throws {
        // Test custom banner initialization
        let customBanner = BannerView(
            title: "Custom Title",
            message: "Custom message",
            image: nil,
            backgroundColor: .purple,
            textColor: .white,
            duration: 4.0,
            position: .top
        )
        XCTAssertNotNil(customBanner)
    }
    
    func testCustomAlertViewInitialization() throws {
        // Test custom alert initialization
        let customAlert = CustomAlertView(
            title: "Custom Title",
            subtitle: "Custom subtitle",
            primaryButton: ("OK", {}),
            secondaryButton: ("Cancel", {}),
            backgroundColor: .white,
            foregroundColor: .black,
            primaryButtonColor: .blue,
            secondaryButtonColor: .gray,
            cornerRadius: 16,
            shadowRadius: 10
        )
        XCTAssertNotNil(customAlert)
    }
}
