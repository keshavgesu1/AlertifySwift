import SwiftUI
import AlertifySwift

@main
struct DemoAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .withMyUI() // This enables all MyUI components
        }
    }
}
