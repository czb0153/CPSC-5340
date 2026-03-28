import SwiftUI

@main
struct FavoritesApp: App {
    @StateObject private var viewModel = FavoritesViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
        }
    }
}