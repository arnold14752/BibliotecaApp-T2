import SwiftUI

// P05: detalle del libro.
struct BookDetailView: View {
    let book: Book
    @State private var showingForm = false

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                RoundedRectangle(cornerRadius: 16)
                    .fill(book.category.color.gradient)
                    .frame(height: 140)
                    .overlay {
                        Image(systemName: book.symbol)
                            .font(.system(size: 56))
                            .foregroundStyle(.white)
                    }

                VStack(spacing: 8) {
                    row("Categoría", book.category.title)
                    Divider()
                    row("Páginas", book.formattedPages)
                }

                Text(book.summary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Button {
                    showingForm = true
                } label: {
                    Label("Registrar lectura", systemImage: "plus")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
            }
            .padding()
        }
        .navigationTitle(book.title)
        .navigationBarTitleDisplayMode(.inline)
        // El formulario se empuja sobre el detalle; dismiss() regresa aquí.
        .navigationDestination(isPresented: $showingForm) {
            ReadingFormView(book: book)
        }
    }

    private func row(_ label: String, _ value: String) -> some View {
        HStack {
            Text(label)
            Spacer()
            Text(value).foregroundStyle(.secondary)
        }
    }
}

#Preview {
    NavigationStack {
        BookDetailView(book: SampleBooks.all[0])
    }
}
