
import SwiftUI

struct ArticleCardView: View {
    let article: Article
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Image(article.imageName)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(height: 180)
                .clipped()
                .accessibilityHidden(true)
            
            VStack(alignment: .leading, spacing: 16) {
                Text(article.category)
                    .font(.caption)
                    .fontWeight(.bold)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(article.categoryColor)
                    .cornerRadius(6)
                
                Text(article.title)
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(article.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .lineLimit(4)
                
                HStack(spacing: 16) {
                    InfoLabel(iconName: "person", text: article.author)
                    Spacer()
                    InfoLabel(iconName: "clock", text: article.readTime)
                }
                .font(.caption)
                .foregroundColor(.secondary)
                
                Button(action: {}) {
                    Text("Ler mais")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding(12)
                        .background(.clear)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                        )
                }
                .tint(.primary)
                .accessibilityHidden(true)
                
            }
            .padding(.top, 12) 
            .padding([.horizontal, .bottom])
        }
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.1), radius: 8, x: 0, y: 4)
        .padding(.horizontal)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(article.title), por \(article.author). Categoria: \(article.category). Tempo de leitura: \(article.readTime).")
        .accessibilityHint("Toque duas vezes para ler o artigo completo.")
        .accessibilityAddTraits(.isButton)
    }
}
