import Foundation
import SwiftData

// P04: modelo persistente. Es una clase (@Model) porque SwiftData necesita
// observar y modificar el mismo objeto; un struct se copia y no sirve para eso.
@Model
final class ReadingLog {
    var name: String
    var category: Category
    var date: Date
    var note: String

    init(name: String, category: Category, date: Date, note: String) {
        self.name = name
        self.category = category
        self.date = date
        self.note = note
    }
}
