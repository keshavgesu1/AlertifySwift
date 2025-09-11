import SwiftUI

/// A language picker view for selecting AlertifySwift language
public struct LanguagePickerView: View {
    @StateObject private var localization = LocalizationManager.shared
    @State private var selectedLanguage: AlertifyLanguage
    
    public init() {
        _selectedLanguage = State(initialValue: LocalizationManager.shared.currentLanguage)
    }
    
    public var body: some View {
        VStack(spacing: 20) {
            Text("Select Language")
                .font(.title2)
                .fontWeight(.bold)
            
            Text("Choose your preferred language for AlertifySwift")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 12) {
                ForEach(AlertifyLanguage.allCases, id: \.self) { language in
                    LanguageOptionView(
                        language: language,
                        isSelected: selectedLanguage == language
                    ) {
                        selectedLanguage = language
                        localization.setLanguage(language)
                    }
                }
            }
            
            Button("Apply") {
                localization.setLanguage(selectedLanguage)
            }
            .buttonStyle(.borderedProminent)
            .disabled(selectedLanguage == localization.currentLanguage)
        }
        .padding()
    }
}

/// Individual language option view
struct LanguageOptionView: View {
    let language: AlertifyLanguage
    let isSelected: Bool
    let onTap: () -> Void
    
    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 8) {
                Text(language.nativeName)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Text(language.displayName)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isSelected ? Color.accentColor.opacity(0.2) : Color(.systemGray6))
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(isSelected ? Color.accentColor : Color.clear, lineWidth: 2)
                    )
            )
        }
        .buttonStyle(PlainButtonStyle())
    }
}


// MARK: - Preview
struct LanguagePickerView_Previews: PreviewProvider {
    static var previews: some View {
        LanguagePickerView()
            .padding()
    }
}
