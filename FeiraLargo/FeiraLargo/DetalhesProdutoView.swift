//
//  DetalhesProdutoView.swift
//  FeiraLargo
//
//  Created by user286014 on 6/17/26.
//
import SwiftUI

struct DetalhesProdutoView: View {
    let produto: ProdutoArtesanal
    @ObservedObject var viewModel: FeiraViewModel
    
    // 1. Variável que controla se o pop-in está visível
    @State private var mostrarNotificacao = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                Image(systemName: produto.imagemNome)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(maxWidth: .infinity, maxHeight: 300)
                    .padding()
                    .background(Color.secondary.opacity(0.1))
                    .cornerRadius(12)
                    .accessibilityLabel("Imagem detalhada de \(produto.nome)")
                    .accessibilitySortPriority(0)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(produto.nome)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .accessibilitySortPriority(1)
                    
                    Text("Produzido por \(produto.artesao)")
                        .font(.title3)
                        .foregroundColor(.secondary)
                    
                    Text(produto.categoria)
                        .font(.caption)
                        .fontWeight(.bold)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.blue.opacity(0.15))
                        .foregroundColor(.blue)
                        .cornerRadius(8)
                    
                    Text(formatarMoeda(produto.preco))
                        .font(.title2)
                        .fontWeight(.semibold)
                        .padding(.top, 8)
                        .accessibilityLabel("Preço: \(formatarPrecoVoiceOver(produto.preco))")
                    
                    Divider().padding(.vertical)
                    
                    Text("Sobre a peça")
                        .font(.headline)
                    
                    Text(produto.descricao)
                        .font(.body)
                    
                    Spacer(minLength: 40)
                    
                    // MARK: Botão de Contato
                    Button(action: {
                        // 2. Mostra a notificação com uma animação de mola (spring)
                        withAnimation(.spring()) {
                            mostrarNotificacao = true
                        }
                        
                        // 3. Oculta a notificação automaticamente após 3 segundos
                        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                            withAnimation(.easeOut) {
                                mostrarNotificacao = false
                            }
                        }
                    }) {
                        Text("Entrar em contato com o Artesão")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(minHeight: 44)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(12)
                    }
                }
                .padding(.horizontal)
            }
        }
        // 4. Overlay do Pop-in
        .overlay(alignment: .bottom) {
            if mostrarNotificacao {
                HStack(spacing: 12) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                        .font(.title2)
                    
                    VStack(alignment: .leading) {
                        Text("Sucesso!")
                            .font(.headline)
                        Text("Mensagem enviada para \(produto.artesao).")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                }
                .padding()
                .background(Color(UIColor.systemBackground))
                .cornerRadius(16)
                .shadow(color: Color.black.opacity(0.2), radius: 10, x: 0, y: 5)
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
                // 5. Transição suave subindo da parte inferior
                .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: {
                    viewModel.alternarFavorito(id: produto.id)
                }) {
                    Image(systemName: produto.isFavorito ? "heart.fill" : "heart")
                        .foregroundColor(produto.isFavorito ? .red : .gray)
                }
                .accessibilityLabel(produto.isFavorito ? "Remover dos favoritos" : "Adicionar aos favoritos")
            }
        }
    }
}
