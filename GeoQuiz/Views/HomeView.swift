//
//  HomeView.swift
//  GeoQuiz
//
//  Created by user290835 on 4/27/26.
//

import SwiftUI


struct HomeView: View {
    @StateObject private var viewModel = QuizViewModel()
    @State private var timerToggle: Bool = false
    @State private var numberOfQuestions: Int = 20
    @State private var startQuiz: Bool = false
    
    let questionOptions = [10, 20, 30, 40]
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [Color.blue.opacity(0.3), Color.purple.opacity(0.3)]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 30) {
                    Spacer()
                    
                    VStack(spacing: 10) {
                        Text("🌍")
                            .font(.system(size: 80))
                        
                        Text("Geo Rush")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        Text("Test your geography knowledge!")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.8))
                    }
                    
                    Spacer()
                    
                    VStack(spacing: 20) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Number of Questions")
                                .font(.headline)
                                .foregroundColor(.white)
                            
                            HStack(spacing: 10) {
                                ForEach(questionOptions, id: \.self) { num in
                                    Button(action: {
                                        numberOfQuestions = num
                                    }) {
                                        Text("\(num)")
                                            .font(.body)
                                            .fontWeight(.bold)
                                            .foregroundColor(numberOfQuestions == num ? .blue : .white)
                                            .frame(maxWidth: .infinity)
                                            .padding(.vertical, 10)
                                            .background(
                                                RoundedRectangle(cornerRadius: 10)
                                                    .fill(numberOfQuestions == num ? Color.white : Color.white.opacity(0.2))
                                            )
                                    }
                                }
                            }
                            
                            HStack {
                                Image(systemName: "clock.fill")
                                    .foregroundColor(.yellow)
                                
                                Text("Enable Time (15s)")
                                    .font(.headline)
                                    .foregroundColor(.white)
                                
                                Spacer()
                                
                                Toggle("", isOn: $timerToggle)
                                    .labelsHidden()
                            }
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.white.opacity(0.15))
                        )
                        .padding(.horizontal)
                        
                        Spacer()
                        
                        Button(action: {
                            viewModel.startQuiz(numberOfQuestions: numberOfQuestions, timerOn: timerToggle)
                            startQuiz = true
                        }) {
                            Text("Start Quiz")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.blue)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 20)
                                        .fill(Color.white)
                                )
                                .shadow(radius: 5)
                        }
                        .padding(.horizontal)
                        
                        Spacer()
                    }
                }
                .navigationBarBackButtonHidden(true)
            }
            .navigationDestination(isPresented: $startQuiz) {
                QuizView(viewModel: viewModel)
            }
        }
    }
}
