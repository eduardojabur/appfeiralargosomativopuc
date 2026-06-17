import Foundation

func formatarMoeda(_ valor: Double) -> String {
    let formatter = NumberFormatter()
    formatter.numberStyle = .currency
    formatter.locale = Locale(identifier: "pt_BR")
    return formatter.string(from: NSNumber(value: valor)) ?? "R$ 0,00"
}

func formatarPrecoVoiceOver(_ valor: Double) -> String {
    let reais = Int(valor)
    let centavos = Int((valor - Double(reais)) * 100)
    
    var texto = "\(reais) reais"
    if centavos > 0 {
        texto += " e \(centavos) centavos"
    }
    return texto
}
