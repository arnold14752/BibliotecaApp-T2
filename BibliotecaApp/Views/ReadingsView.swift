import SwiftUI
import SwiftData

// P04: pestaña «Mis lecturas».
struct ReadingsView: View {
    @Environment(\.modelContext) private var modelContext

    // @Query lee de SwiftData y la vista se redibuja sola cuando hay cambios.
    @Query(sort: \ReadingLog.date, order: .reverse) private var logs: [ReadingLog]

    var body: some View {
        NavigationStack {
            Group {
                if logs.isEmpty {
                    ContentUnavailableView("Aún no tienes lecturas",
                                           systemImage: "bookmark",
                                           description: Text("Registra una lectura desde el detalle de un libro."))
                } else {
                    List(logs) { log in
                        VStack(alignment: .leading, spacing: 2) {
                            Text(log.name)
                                .font(.headline)
                            Text("\(log.category.title) · \(log.date.formatted(date: .abbreviated, time: .omitted))")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                            Text(log.note)
                        }
                        .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                            Button(role: .destructive) {
                                modelContext.delete(log)
                            } label: {
                                Label("Eliminar", systemImage: "trash")
                            }
                        }
                    }
                }
            }
            .navigationTitle("Mis lecturas")
        }
    }
}

#Preview {
    ReadingsView()
        .modelContainer(for: ReadingLog.self, inMemory: true)
}
