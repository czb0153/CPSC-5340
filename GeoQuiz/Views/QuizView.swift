//
// QuizView.swift
//
//
// Created by user290835 on 427/26.
//

import SwiftUI

struct QuizView: View {
    @ObservedObject var viewModel: QuizViewModel
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.blue.opacity(0.3), Color.purple.opacity(0.3)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            if viewModel.quizFinished {
                ResultView(viewModel: viewModel)
            } else if let question = viewModel.currentQuestion {
                VStack(spacing: 20) {
                    
                    HStack{
                        Text("Question: \(viewModel.currentQuestionIndex + 1)/\(viewModel.totalQuestions)")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        Spacer()
                        
                        Text("Score: \(viewModel.score)")
                            .font(.headline)
                            .foregroundColor(.yellow)
                    }
                    .padding(.horizontal)
                    
                    ProgressView(value: viewModel.progress)
                        .progressViewStyle(LinearProgressViewStyle(tint: .yellow))
                        .padding(.horizontal)
                    
                    if viewModel.timerEnabled {
                        HStack {
                            Image(systemName: "clock.fill")
                                .foregroundColor(viewModel.timeRemaining <= 5 ? .red : .white)
                            
                            Text("\(viewModel.timeRemaining)s")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(viewModel.timeRemaining <= 5 ? .red : .white)
                        }
                        .padding(12)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.black.opacity(0.3))
                        )
                    }
                    
                    Spacer()
                    
                    if question.type == .flag, let flag = question.flag {
                        Text(flag)
                            .font(.system(size: 70))
                            .shadow(radius: 10)
                    }
                    
                    Text(question.questionText)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    Text(question.type == .capital ? "Capital" : "Flag")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(
                            Capsule()
                                .fill(question.type == .capital ? Color.orange.opacity(0.8) : Color.green.opacity(0.8))
                        )
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    VStack(spacing: 12) {
                        ForEach(question.options, id: \.self) { option in
                            Button(action : {
                                viewModel.selectAnswer(option)
                            }) {
                                HStack {
                                    Text(option)
                                        .font(.body)
                                        .fontWeight(.semibold)
                                        .foregroundColor(.white)
                                        .multilineTextAlignment(.leading)
                                    
                                    Spacer()
                                    
                                    if viewModel.isAnswered {
                                        if option == question.correctAnswer {
                                            Image(systemName: "checkmark.circle.fill")
                                                .foregroundColor(.green)
                                        } else if option == viewModel.selectedAnswer {
                                            Image(systemName: "xmark.circle.fill")
                                                .foregroundColor(.red)
                                        }
                                    }
                                }
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(backgroundColor(for: option, question: question))
                                )
                            }
                            .disabled(viewModel.isAnswered)
                        }
                    }
                    .padding(.horizontal)
                    
                    Spacer()
                    
                    if viewModel.isAnswered {
                        Button(action: {
                            viewModel.nextQuestion()
                        }) {
                            Text(viewModel.currentQuestionIndex + 1 == viewModel.totalQuestions ? "See Results" : "Next Question")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color.blue)
                                )
                        }
                        .padding(.horizontal)
                    }
                    
                    Spacer()
                    
                }
                .padding(.top)
            }
        }
        .navigationBarBackButtonHidden(true)
    }
    
    private func backgroundColor(for option: String, question: Question) -> Color {
        if !viewModel.isAnswered {
            return Color.white.opacity(0.2)
        }
        
        if option == question.correctAnswer {
            return Color.green.opacity(0.6)
        }
        
        if option == viewModel.selectedAnswer && option != question.correctAnswer {
            return Color.red.opacity(0.6)
        }
        
        return Color.white.opacity(0.1)
    }
}
