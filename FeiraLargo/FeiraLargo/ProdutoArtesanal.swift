import Foundation

struct ProdutoArtesanal: Identifiable {
    let id = UUID()
    var nome: String
    var artesao: String
    var preco: Double
    var categoria: String
    var imagemNome: String
    var descricao: String
    var isFavorito: Bool = false
}
