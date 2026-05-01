//
//  QuizViewModel.swift
//  GeoQuiz
//
//  Created by user290835 on 4/27/26.
//

import Foundation
import Combine

class QuizViewModel: ObservableObject {
    @Published var questions: [Question] = []
    @Published var currentQuestionIndex: Int = 0
    @Published var playerName: String = ""
    @Published var score: Int = 0
    @Published var selectedAnswer: String? = nil
    @Published var isAnswered: Bool = false
    @Published var quizFinished: Bool = false
    
    @Published var timerEnabled: Bool = false
    @Published var timeRemaining: Int = 15
    @Published var totalTimeTaken: Int = 0
    
    private var timer: Timer?
    private var timePerQuestion: Int = 15
    private let firestoreService = FirestoreService()
    
    var currentQuestion: Question? {
        guard currentQuestionIndex < questions.count else { return nil }
        return questions[currentQuestionIndex]
    }
    
    var progress: Double {
        guard !questions.isEmpty  else { return 0 }
        return Double(currentQuestionIndex) / Double(questions.count)
    }
    
    var totalQuestions: Int {
        return questions.count
    }
    
    func startQuiz(numberOfQuestions: Int = 10, timerOn: Bool = false) {
        questions = QuestionBank.generateQuestions(count: numberOfQuestions)
        currentQuestionIndex = 0
        score = 0
        selectedAnswer = nil
        isAnswered = false
        quizFinished = false
        timerEnabled = timerOn
        totalTimeTaken = 0
        
        if timerEnabled {
            startTimer()
        }
    }
    
    func selectAnswer(_ answer: String) {
        guard !isAnswered else { return }
        
        selectedAnswer = answer
        isAnswered = true
        
        stopTimer()
        
        if answer == currentQuestion?.correctAnswer {
            score += 1
        }
    }
    
    func nextQuestion() {
        if currentQuestionIndex + 1 < questions.count {
            currentQuestionIndex += 1
            selectedAnswer = nil
            isAnswered = false
            
            if timerEnabled {
                startTimer()
            }
        } else {
            quizFinished = true
        }
    }
    
    private func startTimer() {
        timeRemaining = timePerQuestion
        stopTimer()
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            
            DispatchQueue.main.async {
                if self.timeRemaining > 0 {
                    self.timeRemaining -= 1
                    self.totalTimeTaken += 1
                } else {
                    self.isAnswered = true
                    self.selectedAnswer = nil
                    self.stopTimer()
                }
            }
        }
    }
    
    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }
    
    private func saveScore() {
        firestoreService.saveScore(
            playerName: playerName,
            score: score,
            totalQuestions: totalQuestions
        )
    }
    
    func submitScore() {
        firestoreService.saveScore(
            playerName: playerName,
            score: score,
            totalQuestions: totalQuestions
        )
    }
    
    func resetQuiz() {
        stopTimer()
        questions = []
        currentQuestionIndex = 0
        score = 0
        selectedAnswer = nil
        isAnswered = false
        quizFinished = false
        timeRemaining = timePerQuestion
        totalTimeTaken = 0
    }
}
