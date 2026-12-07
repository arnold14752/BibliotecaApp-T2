import SwiftUI
import Observation

// Estados de la pantalla Catálogo.
enum LoadState {
    case loading
    case loaded
    case failed(String)
}

// P02 y P03: toda la lógica del Catálogo vive aquí. La vista solo dibuja.
// @MainActor: las propiedades que cambian la pantalla se modifican en el hilo principal.
@Observable
@MainActor
final class BooksViewModel {
    var books: [Book] = []
    var selectedCategory: Category? = nil      // nil = «Todos»
    var simulateError = false                  // interruptor del menú
    private(set) var state: LoadState = .loading

    private let service = BookService()
    private var lastLoadSimulatedError: Bool?  // evita recargar al volver a la pestaña

    // Propiedad calculada: se recalcula sola cuando cambia books o selectedCategory.
    var filteredBooks: [Book] {
        guard let selectedCategory else { return books }
        return books.filter { $0.category == selectedCategory }
    }

    func load() async {
        // Si ya cargó con el mismo valor del interruptor, no vuelve a pedir datos.
        if case .loaded = state, lastLoadSimulatedError == simulateError { return }

        state = .loading
        do {
            // await: espera 2 s SIN bloquear el hilo principal.
            books = try await service.fetchBooks(simulateError: simulateError)
            lastLoadSimulatedError = simulateError
            state = .loaded
        } catch is CancellationError {
            // La tarea se canceló (salió de la pantalla): no es un error para el usuario.
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
