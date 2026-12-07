import Foundation

// Errores del servicio
enum BookServiceError: LocalizedError {
    case noConnection

    var errorDescription: String? {
        "No se pudieron cargar los libros. Revisa tu conexión e inténtalo de nuevo."
    }
}

// Servicio SIMULADO: se comporta como un servidor lento, pero funciona sin internet.
struct BookService {
    // Tarda 2 segundos. Si `simulateError` es true, falla con `noConnection`.
    func fetchBooks(simulateError: Bool) async throws -> [Book] {
        try await Task.sleep(for: .seconds(2))
        if simulateError { throw BookServiceError.noConnection }
        return SampleBooks.all
    }
}
