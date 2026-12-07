import SwiftUI

// P01: tarjeta reutilizable del catálogo.
struct BookCard: View {
    let book: Book

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            RoundedRectangle(cornerRadius: 12)
                .fill(book.category.color.gradient)
                .frame(height: 90)
                .overlay {
                    Image(systemName: book.symbol)
                        .font(.largeTitle)
                        .foregroundStyle(.white)
                }

            // reservesSpace: reserva siempre 2 líneas -> todas las tarjetas miden lo mismo.
            Text(book.title)
                .font(.subheadline.bold())
                .lineLimit(2, reservesSpace: true)
                .multilineTextAlignment(.leading)

            Text(book.category.title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    BookCard(book: SampleBooks.all[0])
        .padding()
        .frame(width: 180)
}
