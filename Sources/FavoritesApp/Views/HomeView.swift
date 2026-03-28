import SwiftUI

struct HomeView: View {
    @EnvironmentObject var viewModel: FavoritesViewModel

    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Cities")) {
                    ForEach(viewModel.cities) { city in 
                        CityRowView(city: city) {
                            viewModel.toggleCityFavorite(city)
                        }
                    }
                }

                Section(header: Text("Hobbies")) {
                    ForEach(viewModel.hobbies) { hobby in 
                        HobbyRowView(hobby: hobby) {
                            viewModel.toggleHobbyFavorite(hobby)
                        }
                    }
                }

                Section(header: Text(""Books)) {
                    ForEach(viewModel.books) {
                        BookRowView(book: book) { book in 
                            viewModel.toggleBookFavorite(book)
                        }
                    }
                }
            }
            .navigationTitle("Home")
        }
    }
}