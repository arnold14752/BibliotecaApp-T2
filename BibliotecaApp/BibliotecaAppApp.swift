import SwiftUI
import SwiftData

@main
struct BibliotecaAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        // P04: crea la base de datos de SwiftData para ReadingLog
        // y la comparte con todas las vistas por el entorno.
        .modelContainer(for: ReadingLog.self)
    }
}
