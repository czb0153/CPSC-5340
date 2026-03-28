import SwiftUI

struct CityRowView: View {
    let city: CityModel
    let toggleFavorite: () -> Void

    var body: some View {
        HStack {
            Image(city.cityImage)
                .resizable()
                .scaledToFill()
                .frame(width: 60, height: 60)
                .clipShape(RoundedRectangle(cornerRadius: 8))

            Text(city.cityName)
                .font(.headline)

            Spacer()

            Button(action: onToggleFavorite) {
                Image(systemName: city.isFavorite ? "heart.fill" : "heart")
                    .foregroundColor(city.isFavorite ? .red : .gray)
                    .font(.title2)
            }
            .buttonStyle(PlainButtonStyle())
        }
        .padding(.vertical, 4)
    }
}