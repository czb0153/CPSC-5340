//
//  ResultsView.swift
//  GeoQuiz
//
//  Created by user290835 on 4/27/26.
//

import SwiftUI

struct ResultView: View {
    @ObservedObject var viewModel: QuizViewModel
    @State private var nameInput: String = ""
    @State private var scoreSaved: Bool = false
    
    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            Text("🎉")
                .font(.system(size: 80))
            
            Text("Quiz completed!")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.white)
            
            Text("\(viewModel.score)/ \(viewModel.totalQuestions)")
                .font(.system(size: 50, weight: .bold))
                .foregroundColor(.yellow)
            
            let percentage = Int((Double(viewModel.score) / Double(viewModel.totalQuestions)) * 100)
            
            Text("\(percentage)%")
                .font(.title)
                .foregroundColor(.white.opacity(0.8))
            
            Text(scoreEmoji(percentage: percentage))
                .font(.system(size: 60))
            
            if viewModel.timerEnabled {
                HStack {
                    Image(systemName: "clock.fill")
                        .foregroundColor(.yellow)
                    Text("Total time: \(viewModel.totalTimeTaken)s")
                        .foregroundColor(.white)
                }
                .font(.headline)
            }
            
            if !scoreSaved {
                VStack(spacing:12) {
                    Text("Save your score")
                        .font(.headline)
                        .foregroundColor(.white)
                    
                    TextField("Enter your name", text: $nameInput)
                        .textFieldStyle(.roundedBorder)
                        .padding(.horizontal)
                    
                    Button(action: {
                        guard !nameInput.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                        viewModel.playerName = nameInput
                        viewModel.submitScore()
                        scoreSaved = true
                    }) {
                        Text("Save Score")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color.green)
                            )
                    }
                    .padding(.horizontal)
                }
            } else {
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundColor(.green)
                    Text("Score Saved!")
                        .foregroundColor(.white)
                        .fontWeight(.semibold)
                }
            }
            
            Spacer()
            
            Button(action: {
                viewModel.resetQuiz()
            }) {
                Text("Play Again")
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.blue)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white)
                    )
            }
            .padding(.horizontal)
            
            Spacer()
        }
    }
    
    private func scoreEmoji(percentage: Int) -> String {
        switch percentage {
        case 90...100:
            return "👑"
        case 70..<90:
            return "🌟"
        case 50..<70:
            return "👍"
        case 30..<50:
            return "😊"
        default:
            return "👍"
        }
    }
}
         
