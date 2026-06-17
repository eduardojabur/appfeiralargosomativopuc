//
//  ContentView.swift
//  FeiraLargo
//
//  Created by user286014 on 6/17/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = FeiraViewModel()
    
    let colunas = [
        GridItem(.adaptive(minimum: 150), spacing: 16)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: colunas, spacing: 16) {
                    ForEach(viewModel.produtosFiltrados) { produto in
                        NavigationLink(destination: DetalhesProdutoView(produto: produto, viewModel: viewModel)) {
                            CardProdutoView(produto: produto) {
                                viewModel.alternarFavorito(id: produto.id)
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
            .navigationTitle("Feira do Largo")
            .searchable(text: $viewModel.textoBusca, prompt: "Buscar produto ou categoria")
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
