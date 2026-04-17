//
//  ContentView.swift
//  firebase_form
//
//  Created by user290835 on 4/16/26.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    
    var body: some View {
        if authViewModel.currentUser != nil {
            HomeView()
        } else {
            LoginView()
        }
    }
}
