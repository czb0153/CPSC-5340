//
//  ContentView.swift
//  GeoQuiz
//
//  Created by user290835 on 4/27/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Play", systemImage: "gamecontroller.fill")
                }
            LeaderboardView()
                .tabItem{
                    Label("Leaderboard", systemImage: "trophy.fill")
                }
        }
        .tint(.blue)
    }
}
