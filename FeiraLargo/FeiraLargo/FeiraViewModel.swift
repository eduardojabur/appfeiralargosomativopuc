import SwiftUI
import Combine

class FeiraViewModel: ObservableObject {
    @Published var produtos: [ProdutoArtesanal] = [
        ProdutoArtesanal(nome: "Capivara de Madeira", artesao: "João Entalhador", preco: 45.0, categoria: "Madeira", imagemNome: "leaf.fill", descricao: "Uma linda escultura de madeira sustentável representando a famosa capivara dos parques de Curitiba. Finalizada com verniz atóxico."),
        ProdutoArtesanal(nome: "Pierogi Tradicional", artesao: "Dona Maria", preco: 25.0, categoria: "Comidas", imagemNome: "takeoutbag.and.cup.and.straw.fill", descricao: "Porção de pierogi artesanal com recheio de batata e requeijão, acompanhado de molho de calabresa. Clássico do Largo da Ordem."),
        ProdutoArtesanal(nome: "Quadro Óleo sobre Tela", artesao: "Carlos Pintor", preco: 120.0, categoria: "Arte", imagemNome: "paintpalette.fill", descricao: "Pintura original retratando a arquitetura do centro histórico, com foco no bebedouro de cavalos."),
        ProdutoArtesanal(nome: "Cachecol de Lã", artesao: "Tricô da Vovó", preco: 60.0, categoria: "Vestuário", imagemNome: "tshirt.fill", descricao: "Cachecol feito à mão com lã antialérgica, perfeito para enfrentar o frio curitibano.")
    ]
    
    @Published var textoBusca: String = ""
    
    var produtosFiltrados: [ProdutoArtesanal] {
        if textoBusca.isEmpty {
            return produtos
        } else {
            return produtos.filter {
                $0.nome.localizedCaseInsensitiveContains(textoBusca) ||
                $0.categoria.localizedCaseInsensitiveContains(textoBusca)
            }
        }
    }
    
    func alternarFavorito(id: UUID) {
        if let index = produtos.firstIndex(where: { $0.id == id }) {
            produtos[index].isFavorito.toggle()
        }
    }
}
