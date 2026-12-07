// Datos de ejemplo del "servidor". Funcionan sin internet.
enum SampleBooks {
    static let all: [Book] = [
        Book(id: 1, title: "Cien años de soledad", category: .novel, pages: 471, symbol: "book.closed.fill",
             summary: "Gabriel García Márquez. Siete generaciones de los Buendía en Macondo."),
        Book(id: 2, title: "La ciudad y los perros", category: .novel, pages: 352, symbol: "book.closed.fill",
             summary: "Mario Vargas Llosa. La vida de los cadetes en el Colegio Militar Leoncio Prado."),
        Book(id: 3, title: "Pedro Páramo", category: .novel, pages: 128, symbol: "book.closed.fill",
             summary: "Juan Rulfo. Un hombre viaja a Comala en busca de su padre y encuentra un pueblo de voces."),
        Book(id: 4, title: "Rayuela", category: .novel, pages: 600, symbol: "book.closed.fill",
             summary: "Julio Cortázar. Una novela que puede leerse en más de un orden."),
        Book(id: 5, title: "Ficciones", category: .shortStory, pages: 224, symbol: "book.closed.fill",
             summary: "Jorge Luis Borges. Cuentos de laberintos, bibliotecas infinitas y espejos."),
        Book(id: 6, title: "Tradiciones peruanas", category: .shortStory, pages: 480, symbol: "book.closed.fill",
             summary: "Ricardo Palma. Relatos breves y humorísticos sobre la historia del Perú."),
        Book(id: 7, title: "El Aleph", category: .shortStory, pages: 190, symbol: "book.closed.fill",
             summary: "Jorge Luis Borges. Un punto del espacio que contiene todos los puntos."),
        Book(id: 8, title: "El llano en llamas", category: .shortStory, pages: 160, symbol: "book.closed.fill",
             summary: "Juan Rulfo. Historias duras del campo mexicano."),
        Book(id: 9, title: "Los heraldos negros", category: .poetry, pages: 140, symbol: "quote.opening",
             summary: "César Vallejo. Su primer poemario, lleno de dolor y ternura."),
        Book(id: 10, title: "Trilce", category: .poetry, pages: 120, symbol: "quote.opening",
             summary: "César Vallejo. Poemas de lenguaje experimental y muy original."),
        Book(id: 11, title: "Veinte poemas de amor y una canción desesperada", category: .poetry, pages: 96, symbol: "quote.opening",
             summary: "Pablo Neruda. Poemas de amor y de ausencia."),
        Book(id: 12, title: "Canto general", category: .poetry, pages: 450, symbol: "quote.opening",
             summary: "Pablo Neruda. Un gran recorrido poético por la historia y la naturaleza de América.")
    ]
}
