//
//  FirestoreService.swift
//  GeoQuiz
//
//  Created by user290835 on 4/28/26.
//

import Foundation
import FirebaseFirestore

class FirestoreService {
    private let db = Firestore.firestore()
    
    func saveScore(playerName: String, score: Int, totalQuestions: Int) {
        let data: [String: Any] = [
            "playerName": playerName,
            "score": score,
            "totalQuestions": totalQuestions,
            "date": Timestamp(date: Date())
        ]
        
        db.collection("quizResults").addDocument(data: data) { error in
            if let error = error {
                print("Error saving score: \(error.localizedDescription)")
            } else {
                print("Score saved successfully")
            }
        }
    }
    
    func fetchScores(completion: @escaping ([DocumentSnapshot]) -> Void) {
        db.collection("quizResults")
            .order(by: "score", descending: true)
            .limit(to: 20)
            .getDocuments { snapshot, error in
                if let error = error {
                    print("Error fetching scores: \(error.localizedDescription)")
                    completion([])
                } else {
                    completion(snapshot?.documents ?? [])
                }
            }
    }
    
}
