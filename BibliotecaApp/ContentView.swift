import SwiftUI

// P05: TabView con las dos pestañas.
struct ContentView: View {
    var body: some View {
        TabView {
            CatalogView()
                .tabItem { Label("Catálogo", systemImage: "books.vertical") }

            ReadingsView()
                .tabItem { Label("Mis lecturas", systemImage: "bookmark.fill") }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: ReadingLog.self, inMemory: true)
}
