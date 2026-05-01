//
//  QuestionBank.swift
//  GeoQuiz
//
//  Created by user290835 on 4/27/26.
//

import Foundation

struct CountryInfo {
    let name: String
    let capital: String
    let flag: String
}

struct QuestionBank {
    
    static let allCountries: [CountryInfo] = [
        CountryInfo(name: "France", capital: "Paris", flag: "🇫🇷"),
        CountryInfo(name: "Germany", capital: "Berlin", flag: "🇩🇪"),
        CountryInfo(name: "Italy", capital: "Rome", flag: "🇮🇹"),
        CountryInfo(name: "Spain", capital: "Madrid", flag: "🇪🇸"),
        CountryInfo(name: "Portugal", capital: "Lisbon", flag: "🇵🇹"),
        CountryInfo(name: "United Kingdom", capital: "London", flag: "🇬🇧"),
        CountryInfo(name: "Netherlands", capital: "Amsterdam", flag: "🇳🇱"),
        CountryInfo(name: "Belgium", capital: "Brussels", flag: "🇧🇪"),
        CountryInfo(name: "Sweden", capital: "Stockholm", flag: "🇸🇪"),
        CountryInfo(name: "Norway", capital: "Oslo", flag: "🇳🇴"),
        CountryInfo(name: "Denmark", capital: "Copenhagen", flag: "🇩🇰"),
        CountryInfo(name: "Finland", capital: "Helsinki", flag: "🇫🇮"),
        CountryInfo(name: "Poland", capital: "Warsaw", flag: "🇵🇱"),
        CountryInfo(name: "Austria", capital: "Vienna", flag: "🇦🇹"),
        CountryInfo(name: "Switzerland", capital: "Bern", flag: "🇨🇭"),
        CountryInfo(name: "Greece", capital: "Athens", flag: "🇬🇷"),
        CountryInfo(name: "Czech Republic", capital: "Prague", flag: "🇨🇿"),
        CountryInfo(name: "Ireland", capital: "Dublin", flag: "🇮🇪"),
        CountryInfo(name: "Hungary", capital: "Budapest", flag: "🇭🇺"),
        CountryInfo(name: "Romania", capital: "Bucharest", flag: "🇷🇴"),
        CountryInfo(name: "Croatia", capital: "Zagreb", flag: "🇭🇷"),
        CountryInfo(name: "Iceland", capital: "Reykjavik", flag: "🇮🇸"),
        CountryInfo(name: "Ukraine", capital: "Kyiv", flag: "🇺🇦"),
        CountryInfo(name: "Serbia", capital: "Belgrade", flag: "🇷🇸"),
        CountryInfo(name: "Bulgaria", capital: "Sofia", flag: "🇧🇬"),
        
        CountryInfo(name: "Japan", capital: "Tokyo", flag: "🇯🇵"),
        CountryInfo(name: "South Korea", capital: "Seoul", flag: "🇰🇷"),
        CountryInfo(name: "China", capital: "Beijing", flag: "🇨🇳"),
        CountryInfo(name: "India", capital: "New Delhi", flag: "🇮🇳"),
        CountryInfo(name: "Thailand", capital: "Bangkok", flag: "🇹🇭"),
        CountryInfo(name: "Vietnam", capital: "Hanoi", flag: "🇻🇳"),
        CountryInfo(name: "Indonesia", capital: "Jakarta", flag: "🇮🇩"),
        CountryInfo(name: "Philippines", capital: "Manila", flag: "🇵🇭"),
        CountryInfo(name: "Malaysia", capital: "Kuala Lumpur", flag: "🇲🇾"),
        CountryInfo(name: "Singapore", capital: "Singapore", flag: "🇸🇬"),
        CountryInfo(name: "Turkey", capital: "Ankara", flag: "🇹🇷"),
        CountryInfo(name: "Saudi Arabia", capital: "Riyadh", flag: "🇸🇦"),
        CountryInfo(name: "Israel", capital: "Jerusalem", flag: "🇮🇱"),
        CountryInfo(name: "Pakistan", capital: "Islamabad", flag: "🇵🇰"),
        CountryInfo(name: "Bangladesh", capital: "Dhaka", flag: "🇧🇩"),
        CountryInfo(name: "Nepal", capital: "Kathmandu", flag: "🇳🇵"),
        CountryInfo(name: "Sri Lanka", capital: "Colombo", flag: "🇱🇰"),
        CountryInfo(name: "Mongolia", capital: "Ulaanbaatar", flag: "🇲🇳"),
        CountryInfo(name: "Cambodia", capital: "Phnom Penh", flag: "🇰🇭"),
        CountryInfo(name: "Iraq", capital: "Baghdad", flag: "🇮🇶"),
        
        CountryInfo(name: "United States", capital: "Washington D.C.", flag: "🇺🇸"),
        CountryInfo(name: "Canada", capital: "Ottawa", flag: "🇨🇦"),
        CountryInfo(name: "Mexico", capital: "Mexico City", flag: "🇲🇽"),
        CountryInfo(name: "Brazil", capital: "Brasília", flag: "🇧🇷"),
        CountryInfo(name: "Argentina", capital: "Buenos Aires", flag: "🇦🇷"),
        CountryInfo(name: "Colombia", capital: "Bogotá", flag: "🇨🇴"),
        CountryInfo(name: "Chile", capital: "Santiago", flag: "🇨🇱"),
        CountryInfo(name: "Peru", capital: "Lima", flag: "🇵🇪"),
        CountryInfo(name: "Cuba", capital: "Havana", flag: "🇨🇺"),
        CountryInfo(name: "Jamaica", capital: "Kingston", flag: "🇯🇲"),
        CountryInfo(name: "Costa Rica", capital: "San José", flag: "🇨🇷"),
        CountryInfo(name: "Panama", capital: "Panama City", flag: "🇵🇦"),
        CountryInfo(name: "Ecuador", capital: "Quito", flag: "🇪🇨"),
        CountryInfo(name: "Venezuela", capital: "Caracas", flag: "🇻🇪"),
        CountryInfo(name: "Uruguay", capital: "Montevideo", flag: "🇺🇾"),
        
        CountryInfo(name: "Egypt", capital: "Cairo", flag: "🇪🇬"),
        CountryInfo(name: "South Africa", capital: "Pretoria", flag: "🇿🇦"),
        CountryInfo(name: "Nigeria", capital: "Abuja", flag: "🇳🇬"),
        CountryInfo(name: "Kenya", capital: "Nairobi", flag: "🇰🇪"),
        CountryInfo(name: "Morocco", capital: "Rabat", flag: "🇲🇦"),
        CountryInfo(name: "Ethiopia", capital: "Addis Ababa", flag: "🇪🇹"),
        CountryInfo(name: "Ghana", capital: "Accra", flag: "🇬🇭"),
        CountryInfo(name: "Tanzania", capital: "Dodoma", flag: "🇹🇿"),
        CountryInfo(name: "Algeria", capital: "Algiers", flag: "🇩🇿"),
        CountryInfo(name: "Tunisia", capital: "Tunis", flag: "🇹🇳"),
        CountryInfo(name: "Uganda", capital: "Kampala", flag: "🇺🇬"),
        CountryInfo(name: "Senegal", capital: "Dakar", flag: "🇸🇳"),
        CountryInfo(name: "Rwanda", capital: "Kigali", flag: "🇷🇼"),
        CountryInfo(name: "Madagascar", capital: "Antananarivo", flag: "🇲🇬"),
        CountryInfo(name: "Libya", capital: "Tripoli", flag: "🇱🇾"),
        
        CountryInfo(name: "Australia", capital: "Canberra", flag: "🇦🇺"),
        CountryInfo(name: "New Zealand", capital: "Wellington", flag: "🇳🇿"),
        CountryInfo(name: "Fiji", capital: "Suva", flag: "🇫🇯"),
        CountryInfo(name: "Papua New Guinea", capital: "Port Moresby", flag: "🇵🇬"),
        CountryInfo(name: "Samoa", capital: "Apia", flag: "🇼🇸")
    ]
    
    static func generateQuestions(count: Int = 10) -> [Question] {
        var questions: [Question] = []
        let shuffledCountries = allCountries.shuffled()
        let selected = Array(shuffledCountries.prefix(count))
        
        for country in selected {
            let type = QuestionType.allCases.randomElement()!
            
            switch type {
            case .capital:
                questions.append(makeCapitalQuestion(for: country))
            case .flag:
                questions.append(makeFlagQuestion(for: country))
            }
        }
        
        return questions.shuffled()
    }
    
    private static func makeCapitalQuestion(for country: CountryInfo) -> Question {
        let wrongCapitals = allCountries
            .filter { $0.name != country.name }
            .shuffled()
            .prefix(3)
            .map { $0.capital }
        
        let options = (wrongCapitals + [country.capital]).shuffled()
                       
        return Question(
            type: .capital,
            questionText: "What is the capital of \(country.name)?",
            options: options,
            correctAnswer: country.capital,
            flag: nil
        )
    }
    
    private static func makeFlagQuestion(for country: CountryInfo) -> Question {
        let wrongCountries = allCountries
            .filter { $0.name != country.name }
            .shuffled()
            .prefix(3)
            .map { $0.name }
        
        let options = (wrongCountries + [country.name]).shuffled()
        return Question(
            type: .flag,
            questionText: "Which country does this flag belong to?",
            options: options,
            correctAnswer: country.name,
            flag: country.flag
        )
    }
}
