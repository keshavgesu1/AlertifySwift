


import SwiftUI
import AlertifySwift

struct ContentView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 30) {
                    // Header
                    VStack(spacing: 8) {
                        Text("AlertifySwift Demo")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Text("Test all UI components")
                            .font(.title2)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top)
                    
                    // MyUI One-Line Examples
                    VStack(alignment: .leading, spacing: 16) {
                        Text("🚀 MyUI One-Line API")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        VStack(spacing: 12) {
                            Button("Success Toast") {
                                MyUI.showSuccessToast("Profile updated 🎉")
                            }
                            .buttonStyle(.borderedProminent)
                            
                            Button("Error Toast") {
                                MyUI.showErrorToast("Something went wrong!")
                            }
                            .buttonStyle(.bordered)
                            .foregroundColor(.red)
                            
                            Button("Warning Toast") {
                                MyUI.showWarningToast("Please check your input")
                            }
                            .buttonStyle(.bordered)
                            .foregroundColor(.orange)
                            
                            Button("Info Toast") {
                                MyUI.showInfoToast("This is informational")
                            }
                            .buttonStyle(.bordered)
                            .foregroundColor(.blue)
                        }
                    }
                    
                    // Banner Examples
                    VStack(alignment: .leading, spacing: 16) {
                        Text("🏷️ Banner Notifications")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        VStack(spacing: 12) {
                            Button("Success Banner") {
                                MyUI.showSuccessBanner(
                                    title: "Success!",
                                    message: "Your changes have been saved successfully."
                                )
                            }
                            .buttonStyle(.borderedProminent)
                            
                            Button("Error Banner") {
                                MyUI.showErrorBanner(
                                    title: "Error",
                                    message: "Something went wrong. Please try again."
                                )
                            }
                            .buttonStyle(.bordered)
                            .foregroundColor(.red)
                            
                            Button("Warning Banner") {
                                MyUI.showWarningBanner(
                                    title: "Warning",
                                    message: "Please check your input before proceeding."
                                )
                            }
                            .buttonStyle(.bordered)
                            .foregroundColor(.orange)
                        }
                    }
                    
                    // Alert Examples
                    VStack(alignment: .leading, spacing: 16) {
                        Text("💬 Custom Alerts")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        VStack(spacing: 12) {
                            Button("Confirmation Alert") {
                                MyUI.showConfirmationAlert(
                                    title: "Delete Item",
                                    message: "Are you sure you want to delete this item? This action cannot be undone."
                                ) {
                                    MyUI.showSuccessToast("Item deleted successfully!")
                                }
                            }
                            .buttonStyle(.borderedProminent)
                            
                            Button("Destructive Alert") {
                                MyUI.showDestructiveAlert(
                                    title: "Delete Account",
                                    message: "This will permanently delete your account and all data."
                                ) {
                                    MyUI.showSuccessToast("Account deleted")
                                }
                            }
                            .buttonStyle(.bordered)
                            .foregroundColor(.red)
                            
                            Button("Success Alert") {
                                MyUI.showAlert(
                                    title: "Success!",
                                    message: "Your operation completed successfully."
                                )
                            }
                            .buttonStyle(.bordered)
                            .foregroundColor(.green)
                        }
                    }
                    
                    // Loader Examples
                    VStack(alignment: .leading, spacing: 16) {
                        Text("⏳ Loading States")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        VStack(spacing: 12) {
                            Button("Spinning Loader") {
                                MyUI.showLoader(type: .spinningCircle, colors: [.blue, .purple])
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                                    MyUI.hideLoader()
                                    MyUI.showSuccessToast("Loading complete!")
                                }
                            }
                            .buttonStyle(.borderedProminent)
                            
                            Button("Pulsating Loader") {
                                MyUI.showLoader(type: .pulsatingDots, colors: [.red, .orange, .yellow])
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                                    MyUI.hideLoader()
                                    MyUI.showInfoToast("Process finished")
                                }
                            }
                            .buttonStyle(.bordered)
                            .foregroundColor(.orange)
                            
                            Button("Gradient Loader") {
                                MyUI.showLoader(type: .gradientSpinner, colors: [.green, .blue, .purple, .pink])
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                                    MyUI.hideLoader()
                                    MyUI.showSuccessToast("All done! 🎉")
                                }
                            }
                            .buttonStyle(.bordered)
                            .foregroundColor(.purple)
                        }
                    }
                    
                    // Traditional Components
                    VStack(alignment: .leading, spacing: 16) {
                        Text("🎨 Traditional Components")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 20) {
                            ForEach(LoaderType.allCases, id: \.self) { type in
                                VStack(spacing: 8) {
                                    LoaderView(
                                        type: type,
                                        colors: [.blue, .purple, .pink],
                                        size: 40
                                    )
                                    
                                    Text(type.displayName)
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(12)
                            }
                        }
                    }
                    
                    // Localization Examples
                    VStack(alignment: .leading, spacing: 16) {
                        Text("🌍 Localization")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        VStack(spacing: 12) {
                            Button("Set French") {
                                MyUI.setLanguage(.french)
                            }
                            .buttonStyle(.borderedProminent)
                            
                            Button("Set Spanish") {
                                MyUI.setLanguage(.spanish)
                            }
                            .buttonStyle(.bordered)
                            .foregroundColor(.orange)
                            
                            Button("Set German") {
                                MyUI.setLanguage(.german)
                            }
                            .buttonStyle(.bordered)
                            .foregroundColor(.purple)
                            
                            Button("Localized Success Toast") {
                                MyUI.showSuccessToastLocalized()
                            }
                            .buttonStyle(.bordered)
                            .foregroundColor(.green)
                            
                            Button("Localized Error Banner") {
                                MyUI.showErrorBannerLocalized()
                            }
                            .buttonStyle(.bordered)
                            .foregroundColor(.red)
                            
                            Button("Localized Confirmation Alert") {
                                MyUI.showConfirmationAlertLocalized {
                                    MyUI.showSuccessToastLocalized()
                                }
                            }
                            .buttonStyle(.bordered)
                            .foregroundColor(.blue)
                        }
                        
                        // Language Selection
                        HStack {
                            Text("Current Language:")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            
                            Spacer()
                            
                            Text(MyUI.getCurrentLanguage().nativeName)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                        }
                        .padding(.horizontal)
                        .padding(.vertical, 8)
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                    }
                    
                    // Dismiss All
                    Button("Dismiss All") {
                        MyUI.dismissAll()
                    }
                    .buttonStyle(.bordered)
                    .foregroundColor(.secondary)
                }
                .padding()
            }
            .navigationTitle("AlertifySwift")
        }
    }
}

#Preview {
    ContentView()
        .withMyUI()
}
