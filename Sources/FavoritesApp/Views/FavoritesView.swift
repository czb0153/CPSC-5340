import SwiftUI

struct FavoritesView: View {
    @StateObject private var viewModel = FavoritesViewModel()

    var body: some View {
        NavigationView {
            List {
                if !viewModel.favoriteCities.isEmpty {
                    Section(header: Text("Favorite Cities")) {
                        ForEach(viewModel.favoriteCities) { city in
                            CityRowView(city: city) {
                                viewModel.toggleCityFavorite(city)
                            }
                        }
                    }
                }

                if !viewModel.favoriteHobbies.isEmpty {
                    Section(header: Text("Favorite Hobbies")) {
                        ForEach(viewModel.favoriteHobbies) { hobby in
                            HobbyRowView(hobby: hobby) {
                                viewModel.toggleFavoriteHobby(hobby)
                            }
                        }
                    }
                }

                if !viewModel.favoriteBooks.isEmpty {
                    Section(header: Text("Favorite Books")) {
                        ForEach(viewModel.favoriteBooks) { book in 
                            BookRowView(book: book) {
                                viewModel.toggleFavoriteBook(book)
                            }
                        }
                    }
                }

                if viewModel.favoriteCities.isEmpty &&
                    viewModel.favoriteHobbies.isEmpty &&
                    viewModel.favoriteBooks.isEmpty {
                    Text("No favorites yet.")
                        .foregroundColor(.gray)
                        .padding()
                }
            }
            .navigationTitle("Favorites")
        }
    }
}