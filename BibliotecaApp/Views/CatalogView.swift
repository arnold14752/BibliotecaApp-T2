import SwiftUI

// P01, P02, P03 y P05: pestaña Catálogo.
struct CatalogView: View {
    @State private var viewModel = BooksViewModel()

    // Columnas adaptables: tantas como quepan con mínimo 150 pt cada una.
    private let columns = [GridItem(.adaptive(minimum: 150), spacing: 12)]

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Catálogo")
                // Navegación por valor: el Book viaja hasta el detalle.
                .navigationDestination(for: Book.self) { book in
                    BookDetailView(book: book)
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Menu {
                            Toggle("Simular error", isOn: $viewModel.simulateError)
                        } label: {
                            Image(systemName: "ellipsis.circle")
                        }
                    }
                }
        }
        // Carga al aparecer; se cancela sola al salir y se reinicia si cambia el interruptor.
        .task(id: viewModel.simulateError) {
            await viewModel.load()
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView("Cargando libros…")
                .frame(maxWidth: .infinity, maxHeight: .infinity)

        case .failed(let message):
            ContentUnavailableView {
                Label("Sin conexión", systemImage: "wifi.slash")
            } description: {
                Text(message)
            } actions: {
                Button("Reintentar") {
                    Task { await viewModel.load() }
                }
                .buttonStyle(.borderedProminent)
            }

        case .loaded:
            VStack(spacing: 0) {
                Picker("Categoría", selection: $viewModel.selectedCategory) {
                    Text("Todos").tag(Category?.none)
                    ForEach(Category.allCases) { category in
                        Text(category.title).tag(Category?.some(category))
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.bottom, 8)

                ScrollView {
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(viewModel.filteredBooks) { book in
                            NavigationLink(value: book) {
                                BookCard(book: book)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                    .padding(.horizontal)
                }
            }
        }
    }
}

#Preview {
    CatalogView()
}
