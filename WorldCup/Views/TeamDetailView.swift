//
//  TeamDetailView.swift
//  WorldCup
//
//  Created by user290835 on 4/3/26.
//

import SwiftUI

struct TeamDetailView: View {
    let team: Team
    @ObservedObject var service: SportsService

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                headerSection
                infoSection
                scheduleSection
                descriptionSection
                Spacer()
            }
            .padding(.bottom, 30)
        }
        .navigationTitle(team.name)
        .background(Color(nsColor: .windowBackgroundColor))
    }

    // MARK: - Header
    private var headerSection: some View {
        VStack(spacing: 12) {
            // Banner
            if let banner = team.strTeamBanner, let url = URL(string: banner) {
                AsyncImage(url: url) { image in
                    image.resizable().scaledToFill()
                } placeholder: {
                    Rectangle().fill(Color.green.opacity(0.15))
                }
                .frame(height: 160)
                .clipped()
                .cornerRadius(12)
                .padding(.horizontal)
            }

            HStack(spacing: 16) {
                if let badge = team.strTeamBadge, let url = URL(string: badge) {
                    AsyncImage(url: url) { image in
                        image.resizable().scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 100, height: 100)
                }

                VStack(alignment: .leading, spacing: 6) {
                    Text(team.name)
                        .font(.title)
                        .fontWeight(.bold)

                    if let alt = team.strAlternate, !alt.isEmpty {
                        Text(alt)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }

                    if let country = team.strCountry {
                        Label(country, systemImage: "globe.americas.fill")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }

                Spacer()

                // Jersey
                if let jersey = team.strTeamJersey, let url = URL(string: jersey) {
                    AsyncImage(url: url) { image in
                        image.resizable().scaledToFit()
                    } placeholder: {
                        EmptyView()
                    }
                    .frame(width: 80, height: 80)
                }
            }
            .padding(.horizontal)
        }
        .padding(.top)
    }

    // MARK: - Info
    private var infoSection: some View {
        VStack(spacing: 0) {
            if let manager = team.strManager {
                infoRow(icon: "person.circle.fill", label: "Manager", value: manager)
                Divider().padding(.leading, 44)
            }
            if let stadium = team.strStadium {
                infoRow(icon: "sportscourt.fill", label: "Stadium", value: stadium)
                Divider().padding(.leading, 44)
            }
            if let capacity = team.strStadiumCapacity, !capacity.isEmpty {
                infoRow(icon: "person.3.fill", label: "Capacity", value: capacity)
                Divider().padding(.leading, 44)
            }
            if let location = team.strStadiumLocation {
                infoRow(icon: "mappin.and.ellipse", label: "Location", value: location)
                Divider().padding(.leading, 44)
            }
            if let year = team.intFormedYear, !year.isEmpty {
                infoRow(icon: "calendar", label: "Founded", value: year)
                Divider().padding(.leading, 44)
            }
            if let website = team.strWebsite, !website.isEmpty {
                infoRow(icon: "link", label: "Website", value: website)
            }
        }
        .background(Color(nsColor: .controlBackgroundColor))
        .cornerRadius(12)
        .padding(.horizontal)
    }

    private func infoRow(icon: String, label: String, value: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.green)
                .frame(width: 24)

            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.caption)
                    .foregroundColor(.secondary)
                Text(value)
                    .font(.body)
            }

            Spacer()
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
    }

    // MARK: - Schedule
    private var scheduleSection: some View {
        let teamEvents = service.events(for: team.name)

        return Group {
            if !teamEvents.isEmpty {
                VStack(alignment: .leading, spacing: 12) {
                    Text("2026 World Cup Schedule")
                        .font(.headline)
                        .padding(.horizontal)

                    ForEach(teamEvents) { event in
                        HStack(spacing: 12) {
                            VStack(spacing: 2) {
                                Text(event.formattedDate)
                                    .font(.caption)
                                    .fontWeight(.medium)
                                Text(event.formattedTime)
                                    .font(.caption2)
                                    .foregroundColor(.secondary)
                            }
                            .frame(width: 80)

                            VStack(alignment: .leading, spacing: 4) {
                                HStack(spacing: 6) {
                                    badgeImage(url: event.strHomeTeamBadge)
                                    Text(event.strHomeTeam ?? "TBD")
                                        .fontWeight(event.strHomeTeam == team.name ? .bold : .regular)
                                }

                                HStack(spacing: 6) {
                                    badgeImage(url: event.strAwayTeamBadge)
                                    Text(event.strAwayTeam ?? "TBD")
                                        .fontWeight(event.strAwayTeam == team.name ? .bold : .regular)
                                }
                            }

                            Spacer()

                            // Score or round
                            if let home = event.intHomeScore, let away = event.intAwayScore,
                               !home.isEmpty, !away.isEmpty {
                                Text("\(home) – \(away)")
                                    .font(.title3)
                                    .fontWeight(.bold)
                                    .foregroundColor(.green)
                            } else {
                                Text(event.roundLabel)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                    .multilineTextAlignment(.trailing)
                            }
                        }
                        .padding()
                        .background(Color(nsColor: .controlBackgroundColor))
                        .cornerRadius(10)
                        .padding(.horizontal)
                    }
                }
            }
        }
    }

    // MARK: - Description
    private var descriptionSection: some View {
        Group {
            if let desc = team.strDescriptionEN, !desc.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("About")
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
        }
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
                .frame(width: 20, height: 20)
            }
        }
    }
}
