

import SwiftUI

struct CustomTabBar: View {
    var body: some View {
        HStack {
            Spacer()
            TabBarButton(iconName: "house", label: "Início")
            Spacer()
            TabBarButton(iconName: "magnifyingglass", label: "Busca")
            Spacer()
            TabBarButton(iconName: "heart", label: "Favoritos")
            Spacer()
            TabBarButton(iconName: "book", label: "Salvos")
            Spacer()
        }
        .padding(.top, 12)
        .padding(.bottom)
        .frame(maxWidth: .infinity)
        .background(
            Color(.systemBackground)
                .edgesIgnoringSafeArea(.bottom)
                .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: -5)
        )
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Barra de navegação principal")
    }
}
