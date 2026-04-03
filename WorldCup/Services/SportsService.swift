//
//  SportsService.swift
//  WorldCup
//
//  Created by user290835 on 4/3/26.
//

import Foundation
import Combine

class SportsService: ObservableObject {
    @Published var teams: [Team] = []
    @Published var events: [Event] = []
    @Published var isLoadingTeams = false
    @Published var isLoadingEvents = false
    @Published var errorMessage: String?

    
    private let leagueID = "4429"
    private let season = "2026"
    private var baseURL = "https://www.thesportsdb.com/api/v1/json/3"
    
    func fetchAll() async {
        await fetchEvents()
        await buildTeamsFromEvents()
    }

    func fetchEvents() async {
        await MainActor.run {
            self.isLoadingEvents = true
            self.errorMessage = nil
        }

        let urlString = "\(baseURL)/eventsseason.php?id=\(leagueID)&s=\(season)"
        guard let url = URL(string: urlString) else {
            await MainActor.run { self.errorMessage = "Invalid URL" }
            return
        }

        do {
            let(data, _) = try await URLSession.shared.data(from: url)
            let decoded = try JSONDecoder().decode(EventResponse.self, from: data)

            await MainActor.run {
                self.events = decoded.events ?? []
                self.isLoadingEvents = false
            }
        } catch {
            await MainActor.run {
                self.errorMessage = "Failed to load events: \(error.localizedDescription)"
                self.isLoadingEvents = false
            }
        }
    }
    
    private func buildTeamsFromEvents() async {
        await MainActor.run {
            self.isLoadingTeams = true
        }
        
        var teamMap: [String: Team] = [:]
        
        for event in events {
            if teamMap[event.strHomeTeam] == nil {
                teamMap[event.strHomeTeam] = Team(
                    idTeam: event.idHomeTeam ?? "",
                    strTeam: event.strHomeTeam,
                    strTeamBadge: event.strHomeTeamBadge ?? "",
                    strDescriptionEN: nil,
                    strCountry: nil,
                    intFormedYear: nil
                )
            }
            
            if teamMap[event.strAwayTeam] == nil {
                teamMap[event.strAwayTeam] = Team(
                    idTeam: event.idAwayTeam ?? "",
                    strTeam: event.strAwayTeam,
                    strTeamBadge: event.strAwayTeamBadge ?? "",
                    strDescriptionEN: nil,
                    strCountry: nil,
                    intFormedYear: nil
                )
            }
        }
        
        await MainActor.run {
            self.teams = teamMap.values.sorted { $0.name < $1.name }
            self.isLoadingTeams = false
        }
    }

    func events(for teamName: String) -> [Event] {
        events.filter {
            $0.strHomeTeam == teamName || $0.strAwayTeam == teamName
        }
    }
}
