//
//  MatchDetailView.swift
//  WorldCup
//
//  Created by user290835 on 4/3/26.
//

import SwiftUI

struct MatchDetailView: View {
    let event: Event

    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                Text(event.roundLabel)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 6)
                    .background(Capsule().fill(Color.green))

                    VStack(spacing: 4) {
                        Text(event.formattedDate)
                            .font(.headline)
                        if !event.formattedTime.isEmpty {
                            Text(event.formattedTime)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                    }

                    HStack(spacing: 24) {
                        VStack(spacing: 8) {
                            teamBadge(url: event.strHomeTeamBadge)
                            Text(event.strHomeTeam ?? "TBD")
                                .font(.title3)
                                .fontWeight(.bold)
                                .multilineTextAlignment(.center)
                        }
                        .frame(maxWidth: .infinity)

                        VStack(spacing: 4) {
                            if let home = event.intHomeScore, let away = event.intAwayScore,
                                !home.isEmpty, !away.isEmpty {
                                    Text("\(home) - \(away)")
                                        .font(.system(size: 36, weight: .bold, design: .rounded))
                                        .foregroundColor(.secondary)
                                }
                        }

                        VStack(spacing: 8) {
                            teamBadge(url: event.strAwayTeamBadge)
                            Text(event.strAwayTeam ?? "TBD")
                                .font(.title3)
                                .fontWeight(.bold)
                                .multilineTextAlignment(.center)
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .padding()
                    .background(Color(nsColor: .controlBackgroundColor))
                    .cornerRadius(16)
                    .padding(.horizontal)

                    VStack(spacing: 12) {
                        if let venue = event.strVenue {
                            Label(venue, systemImage: "sportscourt.fill")
                                .font(.body)
                        }
                        if let city = event.strCity {
                            Label(city, systemImage: "mappin.and.ellipse")
                                .font(.body)
                                .foregroundColor(.secondary)
                        }
                        if let status = event.strStatus, !status.isEmpty {
                            Label(status, systemImage: "clock.fill")
                                .font(.body)
                                .foregroundColor(.orange)
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color(nsColor: .controlBackgroundColor))
                    .cornerRadius(12)
                    .padding(.horizontal)

                    if let thumb = event.strThumb, let url = URL(string: thumb) {
                        AsyncImage(url: url) { image in
                            image.resizable().scaledToFit()
                        } placeholder: {
                            EmptyView()
                        }
                        .cornerRadius(12)
                        .padding(.horizontal)
                    }

                    if let desc = event.strDescriptionEN, !desc.isEmpty {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Match Summary")
                                .font(.headline)
                                .padding(.horizontal)
                            
                            Text(desc)
                                .font(.body)
                                .foregroundColor(.secondary)
                                .padding()
                                .background(Color(nsColor: .controlBackgroundColor))
                                .cornerRadius(12)
                                .padding(.horizontal)

                        }
                    }

                    Spacer()
            }
            .padding(.top)
        }
        .navigationTitle(event.strEvent)
        .background(Color(nsColor: .windowBackgroundColor))
    }
        
    private func teamBadge(url: String?) -> some View {
        Group {
            if let badge = url, let imgURL = URL(string: badge) {
                AsyncImage(url: imgURL) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    ProgressView()
                }
                .frame(width: 80, height: 80)
            } else {
                Image(systemName: "shield.fill")
                    .font(.system(size: 50))
                    .foregroundColor(.gray.opacity(0.3))
            }
        }
    }
}
