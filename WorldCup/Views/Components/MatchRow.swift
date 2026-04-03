//
//  MatchRow.swift
//  WorldCup
//
//  Created by user290835 on 4/3/26.
//

import SwiftUI

struct MatchRow: View {
    let event: Event

    var body: some View {
        HStack(spacing: 8) {
            badgeImage(url: event.strHomeTeamBadge)

            VStack(alignment: .leading, spacing: 2) {
                Text("\(event.strHomeTeam ?? "TBD") vs \(event.strAwayTeam ?? "TBD")")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .lineLimit(1)

                HStack(spacing: 6) {
                    Text(event.formattedDate)
                        .font(.caption)
                        .foregroundColor(.secondary)

                    if !event.formattedTime.isEmpty {
                        Text(".")
                            .foregroundColor(.secondary)

                        Text(event.formattedTime)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }

                if let home = event.intHomeScore, let away = event.intAwayScore,
                   !home.isEmpty, !away.isEmpty {
                    Text("\(home) - \(away)")
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(.green)
                }
            }

            Spacer()

            badgeImage(url: event.strAwayTeamBadge)
        }
        .padding(.vertical, 4)
    }

    private func badgeImage(url: String?) -> some View {
        Group {
            if let badge = url, let imgURL = URL(string: badge) {
                AsyncImage(url: imgURL) { image in
                    image.resizable().scaledToFit()
                } placeholder: {
                    Image(systemName: "shield.fill")
                        .foregroundColor(.gray.opacity(0.3))
                }
                .frame(width: 22, height: 22)
            }
        }
    }
}
