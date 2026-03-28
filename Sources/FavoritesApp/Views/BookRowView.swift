import SwiftUI

struct BookRowView: View {
    let book: BookModel
    let onToggleFavorite: () -> Void

    var body: some View {
        HStack {
            Image(systemName: "book.fill")
                .font(.title2)
                .foregroundColor(.brown)
                .frame(width: 50, height: 50)

            VStack(alignment: .leading, spacing: 4) {
                Text(book.bookTitle)
                    .font(.headline)
                Text(book.bookAuthor)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Spacer()

            Button(action: onToggleFavorite) {
                Image(systemName: book.isFavorite ? "heart.fill" : "heart")
                    .foregroundColor(book.isFavorite ? .red : .gray)
                    .font(.title2)
            }
            .buttonStyle(PlainButtonStyle())
        }
        .padding(.vertical, 4)
    }
}