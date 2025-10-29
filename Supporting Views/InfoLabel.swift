import SwiftUI

struct InfoLabel: View {
    let iconName: String
    let text: String
    
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: iconName)
            Text(text)
        }
        .accessibilityElement(children: .combine)
    }
}
