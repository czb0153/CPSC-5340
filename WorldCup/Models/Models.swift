//
//  Models.swift
//  WorldCup
//
//  Created by user290835 on 4/3/26.
//

import Foundation

struct TeamResponse: Codable {
    let teams: [Team]?
}

struct Team: Codable, Identifiable {
    var id: String { idTeam }
    let idTeam: String
    let strTeam: String
    let strAlternate: String?
    let strSport: String?
    let strLeague: String?
    let strCountry: String?
    let intFormedYear: String?
    let strStadium: String?
    let strStadiumLocation: String?
    let strStadiumCapacity: String?
    let strWebsite: String?
    let strDescriptionEN: String?
    let strTeamBadge: String?
    let strTeamJersey: String?
    let strTeamLogo: String?
    let strTeamBanner: String?
    let strTeamFanart1: String?
    let strGender: String?
    let strManager: String?

    var name: String { strTeam }
    var badge: String? { strTeamBadge }
    
    init(idTeam: String, strTeam: String, strTeamBadge: String?, strDescriptionEN: String?, strCountry: String?, intFormedYear: String?) {
        self.idTeam = idTeam
        self.strTeam = strTeam
        self.strTeamBadge = strTeamBadge
        self.strDescriptionEN = strDescriptionEN
        self.strCountry = strCountry
        self.intFormedYear = intFormedYear
        self.strAlternate = nil
        self.strSport = nil
        self.strLeague = nil
        self.strStadium = nil
        self.strStadiumLocation = nil
        self.strStadiumCapacity = nil
        self.strWebsite = nil
        self.strTeamJersey = nil
        self.strTeamLogo = nil
        self.strTeamBanner = nil
        self.strTeamFanart1 = nil
        self.strGender = nil
        self.strManager = nil
    }
}

struct EventResponse: Codable {
    let events: [Event]?
}

struct Event: Codable, Identifiable {
    var id: String { idEvent }
    let idEvent: String
    let strEvent: String
    let strHomeTeam: String
    let strAwayTeam: String
    let idHomeTeam: String?
    let idAwayTeam: String?
    let intHomeScore: String?
    let intAwayScore: String?
    let dateEvent: String?
    let strTime: String?
    let strThumb: String?
    let strHomeTeamBadge: String?
    let strAwayTeamBadge: String?
    let strStatus: String?
    let strVenue: String?
    let strCity: String?
    let strGroup: String?
    let intRound: String?
    let strRound: String?
    let strSeason: String?
    let strDescriptionEN: String?
    let strPoster: String?

    var formattedDate: String {
        guard let dateEvent = dateEvent else { return ""}
        let inputFormatter = DateFormatter()
        inputFormatter.dateFormat = "yyyy-MM-dd"
        guard let date = inputFormatter.date(from: dateEvent) else { return dateEvent}
        let outputFormatter = DateFormatter()
        outputFormatter.dateFormat = "dd MMM yyyy"
        return outputFormatter.string(from: date)
    }

    var formattedTime: String {
        guard let strTime else { return ""}
        let inFormatter = DateFormatter()
        inFormatter.dateFormat = "HH:mm:ss"
        if let date = inFormatter.date(from: strTime) {
            let outFormatter = DateFormatter()
            outFormatter.dateFormat = "HH:mm"
            return outFormatter.string(from: date)
        }
        return strTime
    }

    var roundLabel: String {
        guard let round = intRound else { return "" }
        switch round {
        case "1":
            return "Group Stage - Matchday 1"
        case "2":
            return "Group Stage - Matchday 2"
        case "3":
            return "Group Stage - Matchday 3"
        case "100":
            return "Round of 32"
        case "150":
            return "Round of 16"
        case "175":
            return "Quarter-finals"
        case "185":
            return "Semi-finals"
        case "190":
            return "Third Place"
        case "200":
            return "Final"
        default:
            return "Round \(round)"
        }
    }
}

struct LeagueResponse: Codable {
    let leagues: [League]?
}

struct League: Codable, Identifiable {
    let idLeague: String
    let strLeague: String
    let strSport: String?
    let strDescriptionEN: String?
    let strBadge: String?
    let strPoster: String?
    let strBanner: String?
    let strLogo: String?
    let strTrophy: String?
    let strCurrentSeason: String?
    let intFormedYear: String?
    let strGender: String?
    let strTVRights: String?
    let strFanArt1: String?

    var id: String { idLeague }
}
