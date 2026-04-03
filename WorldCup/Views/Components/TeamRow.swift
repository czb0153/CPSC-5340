//
//  TeamRow.swift
//  WorldCup
//
//  Created by user290835 on 4/3/26.
//

import SwiftUI

struct TeamRow: View {
    let team: Team

    var body: some View {
        HStack(spacing: 10) {
            if let badge = team.strTeamBadge, let url = URL(string: badge) {
                AsyncImage(url: url) { image in
                    image.resizable().scaledToFit()
                } placeholder: {
                    Image(systemName: "shield.fill")
                        .foregroundColor(.gray.opacity(0.3))
                }
                .frame(width: 28, height: 28)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(team.name)
                    .font(.headline)
                    .lineLimit(1)

                if let country = team.strCountry {
                    Text(country)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.vertical, 2)
    }
}
