import SwiftUI

struct HobbyRowView: View {

    let hobby: HobbyModel
    let onToggleFavorite: () -> Void

    var body: some View {
        HStack {
            Text(hobby.hobbyIcon)
                .font(.largeTitle)
                .frame(width: 50, height: 50)

            Text(hobby.hobbyName)
                .font(.headline)

            Spacer()

            Button(action: onToggleFavorite) {
                Image(systemName: isFavorite ? "heart.fill" : "heart")
                    .foregroundColor(isFavorite ? .red : .gray)
                    .font(.title2)
            }
            .buttonStyle(PlainButtonStyle())
        }
        .padding(.vertical, 4)  
    }
}