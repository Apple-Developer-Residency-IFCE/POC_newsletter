//
//  MainView.swift
//  nexus_hub
//
//  Created by Lucas Gonzaga Andrade on 24/10/25.
//


import SwiftUI

struct MainView: View {
    var body: some View {
        TabView {
            InsightsView()
                .tabItem {
                    Image(systemName: "house")
                    Text("Início")
                }
            
            Text("Tela de Busca")
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Busca")
                }

            Text("Tela de Favoritos")
                .tabItem {
                    Image(systemName: "heart")
                    Text("Favoritos")
                }

            ContentView()
                .tabItem {
                    Image(systemName: "book")
                    Text("Artigos")
                }
        }
    }
}

struct MainView_Previews: PreviewProvider {
    static var previews: some View {
        MainView()
    }
}
