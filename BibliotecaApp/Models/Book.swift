import SwiftUI

// Género. CaseIterable permite recorrerlos con Category.allCases (para el Picker).
enum Category: String, CaseIterable, Identifiable, Codable {
    case novel
    case shortStory
    case poetry

    var id: Self { self }

    // Texto que ve el usuario
    var title: String {
        switch self {
        case .novel: "Novela"
        case .shortStory: "Cuento"
        case .poetry: "Poesía"
        }
    }

    // Color de las tarjetas de esta categoría
    var color: Color {
        switch self {
        case .novel: .indigo
        case .shortStory: .teal
        case .poetry: .purple
        }
    }
}

// Un elemento del catálogo. Es un struct: solo transporta datos (viene del "servidor").
struct Book: Identifiable, Hashable, Codable {
    let id: Int
    let title: String
    let category: Category
    let pages: Int
    let symbol: String       // ícono de SF Symbols
    let summary: String

    // Texto listo para mostrar, por ejemplo "471 págs."
    var formattedPages: String {
        "\(pages) págs."
    }
}
