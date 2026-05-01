//
//  QuizResult.swift
//  GeoQuiz
//
//  Created by user290835 on 4/27/26.
//

import Foundation

struct QuizResult: Identifiable, Codable {
    var id: String?
    let playerName: String
    let score: Int
    let totalQuestions: Int
    let difficulty: String
    let date: Date
    
    var percentage: Double {
        Double(score) / Double(totalQuestions) * 100
    }
}
