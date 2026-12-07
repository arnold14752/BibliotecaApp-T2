import SwiftUI
import SwiftData

// P05: formulario «Registrar lectura» con validaciones.
struct ReadingFormView: View {
    let book: Book

    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var date = Date.now
    @State private var note = ""
    @State private var alertMessage = ""
    @State private var showingAlert = false

    var body: some View {
        Form {
            Section("Libro") {
                Text(book.title)
            }
            Section("Datos") {
                // in: ...Date.now -> no deja elegir fechas futuras.
                DatePicker("Fecha", selection: $date, in: ...Date.now, displayedComponents: .date)
                TextField("Nota", text: $note, axis: .vertical)
            }
        }
        .navigationTitle("Registrar lectura")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Guardar", action: save)
            }
        }
        .alert("Datos incorrectos", isPresented: $showingAlert) {
            Button("Entendido") { }
        } message: {
            Text(alertMessage)
        }
    }

    private func save() {
        let trimmed = note.trimmingCharacters(in: .whitespacesAndNewlines)

        // Una regla a la vez; la primera que falla muestra su mensaje.
        if trimmed.isEmpty {
            show("La nota no puede estar vacía.")
            return
        }
        if trimmed.count < 10 {
            show("La nota debe tener al menos 10 caracteres.")
            return
        }
        if trimmed.count > 120 {
            show("La nota no puede superar los 120 caracteres.")
            return
        }

        modelContext.insert(ReadingLog(name: book.title,
                                       category: book.category,
                                       date: date,
                                       note: trimmed))
        dismiss()   // regresa al detalle
    }

    private func show(_ message: String) {
        alertMessage = message
        showingAlert = true
    }
}

#Preview {
    NavigationStack {
        ReadingFormView(book: SampleBooks.all[0])
    }
    .modelContainer(for: ReadingLog.self, inMemory: true)
}
