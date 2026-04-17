//
//  AuthViewModel.swift
//  firebase_form
//
//  Created by user290835 on 4/16/26.
//

import Foundation
import Combine
import FirebaseAuth


enum AuthState {
    case loggedIn
    case loggedOut
}

@MainActor
class AuthViewModel: ObservableObject {
    @Published var authState: AuthState = .loggedOut
    @Published var errorMessage: String? = nil
    @Published var isLoading: Bool = false
    @Published var currentUser: User?
    
    private var authStateListener: AuthStateDidChangeListenerHandle?
    
    init() {
        listenToAuthState()
    }
    
    private func listenToAuthState() {
        authStateListener = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            DispatchQueue.main.async {
                self?.currentUser = user
                self?.authState = user != nil ? .loggedIn : .loggedOut
            }
        }
    }
    
    func signUp(email: String, password: String) {
        guard validate(email: email, password: password) else { return }
        
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let result = try await Auth.auth().createUser(withEmail: email, password: password)
                self.currentUser = result.user
                self.isLoading = false
            } catch {
                self.errorMessage = mapFirebaseError(error)
                self.isLoading = false
            }
        }
    }
    
    func login(email: String, password: String) {
        guard validate(email: email, password: password) else { return }
        
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                let result = try await Auth.auth().signIn(withEmail: email, password: password)
                self.currentUser = result.user
                self.isLoading = false
            } catch {
                self.errorMessage = mapFirebaseError(error)
                self.isLoading = false
            }
        }
    }
    
    func logout() {
        do {
            try Auth.auth().signOut()
            self.currentUser = nil
            self.authState = .loggedOut
        } catch {
            self.errorMessage = error.localizedDescription
        }
    }
    
    private func validate(email: String, password: String) -> Bool {
        errorMessage = nil
        
        guard !email.trimmingCharacters(in: .whitespaces).isEmpty else {
            errorMessage = "Please enter email."
            return false
        }
        
        guard email.contains("@") && email.contains(".") else {
            errorMessage = "Please enter a valid email."
            return false
        }
        
        guard !password.isEmpty else {
            errorMessage = "Please enter a password."
            return false
        }
        
        guard password.count >= 6 else {
            errorMessage = "Password must be at least 6 characters long."
            return false
        }
        
        return true
    }
    
    private func mapFirebaseError(_ error: Error) -> String {
        let nsError = error as NSError
        guard let errorCode = AuthErrorCode(rawValue: nsError.code) else {
            return error.localizedDescription
        }
        
        switch errorCode {
        case .invalidEmail:
            return "Email is invalid!"
        case .emailAlreadyInUse:
            return "Email is already registered!"
        case .weakPassword:
            return "Password is too weak. Use at least 6 characters!"
        case .wrongPassword, .invalidCredential:
            return "Incorrect email or password!"
        case .userNotFound:
            return "User not found!"
        case .networkError:
            return "Network error. Please check connection!"
        case .tooManyRequests:
            return "Too many attempts. Try again later!"
        default:
            return error.localizedDescription
        }
    }
}
