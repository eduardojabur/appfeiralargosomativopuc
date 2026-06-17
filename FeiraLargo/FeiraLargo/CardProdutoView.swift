//
//  CardProdutoView.swift
//  FeiraLargo
//
//  Created by user286014 on 6/17/26.
//
import SwiftUI

struct CardProdutoView: View {
    let produto: ProdutoArtesanal
    let aoTocarFavorito: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: produto.imagemNome)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(height: 100)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.secondary.opacity(0.1))
                .cornerRadius(12)
                .accessibilityLabel("Imagem do produto: \(produto.nome)")
            
            Text(produto.nome)
                .font(.headline)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
            
            // Empurra o preço e o botão de favorito para a base do card
            Spacer(minLength: 0)
            
            HStack {
                Text(formatarMoeda(produto.preco))
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .accessibilityLabel("Preço: \(formatarPrecoVoiceOver(produto.preco))")
                
                Spacer()
                
                Button(action: {
                    aoTocarFavorito()
                }) {
                    Image(systemName: produto.isFavorito ? "heart.fill" : "heart")
                        .foregroundColor(produto.isFavorito ? .red : .gray)
                        .font(.title3)
                }
                .frame(minWidth: 44, minHeight: 44)
                .accessibilityLabel(produto.isFavorito ? "Remover \(produto.nome) dos favoritos" : "Adicionar \(produto.nome) aos favoritos")
            }
        }
        .padding()
        // Garante que o card ocupe todo o espaço vertical disponível na linha do Grid
        .frame(maxHeight: .infinity)
        .background(Color(UIColor.systemBackground))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}
