import Foundation

struct BookModel: Identifiable {
    let id: Int
    var bookTitle: String
    var bookAuthor: String
    var isFavorite: Bool
}