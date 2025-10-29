//
//  ContentView.swift
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    Text("Conteúdo diário criado por especialistas em tecnologia personalizado para você")
                        .font(.title)
                        .fontWeight(.bold)
                        .padding(.horizontal)
                        .accessibilityAddTraits(.isHeader)
                    
                    ForEach(sampleArticles) { article in
                        ArticleCardView(article: article)
                    }
                    
                    Button(action: {}) {
                        Text("Ver todos os artigos")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.teal)
                            .foregroundColor(.white)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    
                }
                .padding(.top)
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    HStack {
                        Image(systemName: "bolt.horizontal.circle.fill")
                            .font(.title2)
                            .foregroundColor(.blue)
                        Text("NexusHub")
                            .font(.title3)
                            .fontWeight(.bold)
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel("NexusHub, página inicial")
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "line.3.horizontal")
                            .font(.title2)
                            .foregroundColor(.primary)
                    }
                    .accessibilityLabel("Menu")
                }
            }
        } 
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
