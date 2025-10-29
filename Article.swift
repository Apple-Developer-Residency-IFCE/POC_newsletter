

import SwiftUI

struct Article: Identifiable {
    let id = UUID()
    let imageName: String
    let category: String
    let title: String
    let description: String
    let author: String
    let readTime: String
    let categoryColor: Color
}

// MARK: - Dados de Exemplo
let sampleArticles = [
    Article(
        imageName: "tech-image-1",
        category: "Inteligência Artificial",
        title: "O impacto da IA no dia a dia",
        description: "A inteligência artificial já influencia desde recomendações de filmes até diagnósticos médicos. Neste artigo, mostramos como ela está transformando rotinas comuns e o que esperar dos próximos anos.",
        author: "Clara Martins",
        readTime: "3 min",
        categoryColor: .blue.opacity(0.15)
    ),
    Article(
        imageName: "tech-image-2",
        category: "Programação",
        title: "Primeiros passos em Front-end",
        description: "Quer começar a criar sites e aplicações web? Veja os fundamentos de HTML, CSS e JavaScript, com dicas práticas para dar os primeiros passos de forma simples e organizada.",
        author: "Luisa Almeida",
        readTime: "5 min",
        categoryColor: .purple.opacity(0.15)
    )
]
