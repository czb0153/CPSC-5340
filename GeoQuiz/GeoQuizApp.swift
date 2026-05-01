//
//  GeoQuizApp.swift
//  GeoQuiz
//
//  Created by user290835 on 4/27/26.
//

import SwiftUI
import FirebaseCore

@main
struct GeoQuizApp: App {
    
    init() {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
