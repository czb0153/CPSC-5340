//
//  LeaderboardView.swift
//  GeoQuiz
//
//  Created by user290835 on 4/27/26.
//

import SwiftUI

struct LeaderboardView: View {
    @StateObject private var viewModel = LeaderboardViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading scores...")
                } else if viewModel.results.isEmpty {
                    VStack(spacing: 15) {
                        Image(systemName: "trophy")
                            .font(.system(size: 60))
                            .foregroundColor(.gray)
                        Text("No scores")
                            .font(.title3)
                            .foregroundColor(.secondary)
                        Text("Start a quiz to get on the board")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                } else {
                    List {
                        ForEach(Array(viewModel.results.enumerated()), id: \.element.id) { index, result in
                            HStack(spacing: 12) {
                                ZStack {
                                    Circle()
                                        .fill(rankColor(index).opacity(0.2))
                                        .frame(width: 36, height: 36)
                                    Text("\(index + 1)")
                                        .font(.headline)
                                        .foregroundColor(rankColor(index))
                                }
                                
                                VStack(alignment: .leading, spacing: 5) {
                                    Text(result.playerName)
                                        .font(.headline)
                                    
                                    HStack(spacing: 10) {
                                        Text(result.difficulty.capitalized)
                                            .font(.caption2)
                                            .fontWeight(.bold)
                                            .padding(.horizontal, 8)
                                            .padding(.vertical, 2)
                                            .background(Color .blue.opacity(0.15))
                                            .cornerRadius(5)
                                        
                                        Text(result.date, style: .date)
                                            .font(.caption2)
                                            .foregroundColor(.secondary)
                                    }
                                }
                                
                                Spacer()
                                
                                VStack(alignment: .trailing, spacing: 2) {
                                    Text("\(result.score)/\(result.totalQuestions)")
                                        .font(.title3)
                                        .fontWeight(.bold)
                                        .foregroundColor(.blue)
                                    Text(String(format: "%.0f%%", result.percentage))
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                            .padding(.vertical, 5)
                        }
                    }
                }
            }
            .navigationTitle("Leaderboard")
            .task {
                await viewModel.fetchResults()
            }
            .refreshable {
                await viewModel.fetchResults()
            }
        }
    }
    
    func rankColor(_ index:Int) -> Color {
        switch index {
        case 0:
            return .yellow
        case 1:
            return .gray
        case 2:
            return .brown
        default:
            return .blue
        }
    }
}
