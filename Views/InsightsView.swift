//
//  InsightsView.swift
//

import SwiftUI

struct InsightsView: View {
    
    @State private var email: String = ""
    
    var body: some View {
        NavigationView {
            
            ScrollView {
                VStack(alignment: .leading, spacing: 28) {
                    
                    headerView
                        .padding(.horizontal)

                    Text("Receba análises exclusivas sobre tendências tecnológicas, programação e inovação através de conteúdos semanais criado por especialistas da industria tech.")
                        .font(.callout)
                        .foregroundColor(.secondary)
                        .padding(.horizontal)
                    
                    emailFormView
                        .padding(.horizontal)
                    
                    statsGridView
                        .padding(.horizontal)
                    
                    favoritesView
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
                        VStack(alignment: .leading) {
                            Text("NexusHub")
                                .font(.headline)
                                .fontWeight(.bold)
                            Text("Newsletter")
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel("NexusHub Newsletter")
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
    
    
    private var headerView: some View {
        VStack(alignment: .leading) {
            Text("Insights tecnológicos")
            Text("para seu")
            
            Text("futuro digital")
                .foregroundStyle(
                    LinearGradient(
                        colors: [.orange, .red],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
        }
        .font(.system(.largeTitle, design: .rounded))
        .fontWeight(.bold)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Insights tecnológicos para seu futuro digital")
        .accessibilityAddTraits(.isHeader)
    }
    
    private var emailFormView: some View {
        VStack(spacing: 12) {
            TextField("Seu e-mail", text: $email)
                .padding(14)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .overlay(
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                )
            
            Button(action: {}) {
                Text("Quero receber insights")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            
            Text("Inscreva-se agora na newsletter para receber insights semanais sobre tecnologia")
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
    }
    
    private var statsGridView: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                VStack(spacing: 4) {
                    HStack {
                        Text("5")
                            .font(.title)
                            .fontWeight(.bold)
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.headline)
                    }
                    Text("Avaliação")
                        .font(.callout)
                }
                .foregroundColor(.blue.opacity(0.8))
                .frame(maxWidth: .infinity, minHeight: 90)
                .background(Color.white)
                .cornerRadius(16)
                .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 4)
                .accessibilityElement(children: .combine)
                .accessibilityLabel("Avaliação: 5 estrelas")

                
                VStack(spacing: 4) {
                    Text("+50K")
                        .font(.title)
                        .fontWeight(.bold)
                    Text("Inscritos")
                        .font(.callout)
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity, minHeight: 90)
                .background(Color.blue.opacity(0.8))
                .cornerRadius(16)
                .accessibilityElement(children: .combine)
            }
            
            HStack(spacing: 12) {
                
                Image("vintage-tech")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(maxWidth: .infinity, minHeight: 120)
                    .clipped()
                    .cornerRadius(16)
                    .accessibilityLabel("Equipamentos de tecnologia antigos, como computadores e teclados.")
                
                VStack(spacing: 4) {
                    Text("+900")
                        .font(.title)
                        .fontWeight(.bold)
                    Text("Dicas publicadas")
                        .font(.callout)
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity, minHeight: 120)
                .background(Color.blue)
                .cornerRadius(16)
                .accessibilityElement(children: .combine)
            }
        }
    }
    
    private var favoritesView: some View {
        HStack(alignment: .bottom, spacing: 16) {
            Text("Relembre insights, descubra detalhes que passaram despercebidos e continue explorando suas leituras favoritas sem perder nada.")
                .font(.footnote)
                .foregroundColor(.secondary)
                .frame(minWidth: 0, maxWidth: .infinity)

            VStack(alignment: .leading) {
                Text("Seus favoritos")
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Spacer()
                
                Image(systemName: "heart.fill")
                    .foregroundColor(.white)
                    .font(.title2)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .accessibilityHidden(true)
            }
            .padding()
            .frame(minWidth: 0, maxWidth: .infinity)
            .frame(height: 120)
            .background(
                LinearGradient(
                    colors: [Color.orange.opacity(0.9), Color.red.opacity(0.7)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .cornerRadius(20)
            .shadow(color: .orange.opacity(0.3), radius: 10, y: 5)
            .accessibilityElement(children: .combine)
        }
    }
}


struct InsightsView_Previews: PreviewProvider {
    static var previews: some View {
        InsightsView()
    }
}
