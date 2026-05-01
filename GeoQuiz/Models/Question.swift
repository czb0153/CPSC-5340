//
//  Question.swift
//  GeoQuiz
//
//  Created by user290835 on 4/27/26.
//

import Foundation

enum QuestionType: CaseIterable {
    case capital
    case flag
}

struct Question {
    let type: QuestionType
    let questionText: String
    let options: [String]
    let correctAnswer: String
    let flag: String?
}
