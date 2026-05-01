//
//  LeaderboardViewModel.swift
//  GeoQuiz
//
//  Created by user290835 on 4/27/26.
//


import FirebaseFirestore
import Foundation
import Combine

@MainActor
class LeaderboardViewModel: ObservableObject {
    @Published var results: [QuizResult] = []
    @Published var isLoading: Bool = false
    
    private let db = Firestore.firestore()
    
    func saveResult(_ result: QuizResult) async {
        do {
            let data: [String: Any] = [
                "playerName": result.playerName,
                "score": result.score,
                "totalQuestions": result.totalQuestions,
                "dificulty": result.difficulty,
                "date": Timestamp(date: result.date)
            ]
            try await db.collection("quizResults").addDocument(data: data)
        } catch {
            print("Error saving result: \(error.localizedDescription)")
        }
    }
    
    func fetchResults() async {
        isLoading = true
        
        do {
            let snapshot = try await db.collection("quizResults")
                .order(by: "score", descending: true)
                .limit(to: 20)
                .getDocuments()
            
            self.results = snapshot.documents.compactMap { doc in
                let data = doc.data()
                guard let playerName = data["playerName"] as? String,
                      let score = data["score"] as? Int,
                      let totalQuestions = data["totalQuestions"] as? Int,
                      let timestamp = data["date"] as? Timestamp else {
                    return nil
                }
                
                return QuizResult(
                    id: doc.documentID,
                    playerName: playerName,
                    score: score,
                    totalQuestions: totalQuestions,
                    difficulty: "",
                    date: timestamp.dateValue()
                )
            }
        } catch {
            print("Error fetching results: \(error.localizedDescription)")
        }
        
        isLoading = false
    }
}
