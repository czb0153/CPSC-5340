//
//  ContentView.swift
//  WorldCup
//
//  Created by user290835 on 4/3/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var service = SportsService()
    @State private var selectedTab = 0

    var body: some View {
        NavigationView {
            sidebar
                .frame(minWidth: 220)

            VStack(spacing: 16) {
                Image(systemName: "sportscourt.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.green.opacity(0.4))
                Text("FIFA World Cup 2026")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text("Select a team or match from the sidebar")
                    .foregroundColor(.secondary)
                Text("🇺🇸 🇲🇽 🇨🇦")
                    .font(.system(size: 40))
                Text("June 11 - July 19, 2026")
                    .font(.headline)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .task {
            await service.fetchAll()
        }
    }

    private var sidebar: some View {
        List {
            Section("Teams (\(service.teams.count))") {
                if service.isLoadingTeams {
                    HStack {
                        ProgressView()
                        Text("Loading teams...")
                            .foregroundColor(.secondary)
                    }
                } else {
                    ForEach(service.teams) { team in
                        NavigationLink(destination: TeamDetailView(team: team, service: service)) {
                            TeamRow(team: team)
                        }
                    }
                }
            }

            Section("Schedule (\(service.events.count) matches)") {
                if service.isLoadingEvents {
                    HStack {
                        ProgressView()
                        Text("Loading schedule...")
                            .foregroundColor(.secondary)
                    }
                } else {
                    ForEach(groupedEvents, id: \.0) { round, events in
                        DisclosureGroup(round) {
                            ForEach(events) { event in
                                NavigationLink(destination: MatchDetailView(event: event)) {
                                    MatchRow(event: event)
                                }
                            }
                        }
                    }
                }
            }
        }
        .listStyle(.sidebar)
        .navigationTitle("World Cup 2026")
    }

    private var groupedEvents: [(String, [Event])] {
        let grouped = Dictionary(grouping: service.events) { $0.roundLabel }
        let order = [
            "Group Stage - Matchday 1",
            "Group Stage - Matchday 2",
            "Group Stage - Matchday 3",
            "Round of 32",
            "Round of 16",
            "Quarter-Finals",
            "Semi-Finals",
            "Third Place Play-off",
            "Final"
        ]
        return order.compactMap { key in
            guard let events = grouped[key], !events.isEmpty else { return nil }
            return (key, events)
        }
    }
}
