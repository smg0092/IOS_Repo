//
//  AuthViewModel.swift
//  AuthentiercatorDemo
//

import Foundation
import FirebaseAuth

class AuthViewModel: ObservableObject {
    @Published var is_logged_in: Bool = false
    @Published var login_error: String?
    @Published var signup_error: String?

    init() {
        check_session()
    }

    func check_session() {
        is_logged_in = Auth.auth().currentUser != nil
    }

    func log_in(email: String, password: String) {
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] result, error in
            DispatchQueue.main.async {
                if let error = error {
                    self?.login_error = error.localizedDescription
                    self?.is_logged_in = false
                } else {
                    self?.is_logged_in = true
                    self?.login_error = nil
                }
            }
        }
    }

    func sign_up(email: String, password: String) {
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] result, error in
            DispatchQueue.main.async {
                if let error = error {
                    self?.signup_error = error.localizedDescription
                    self?.is_logged_in = false
                } else {
                    self?.is_logged_in = true
                    self?.signup_error = nil
                }
            }
        }
    }

    func log_out() {
        do {
            try Auth.auth().signOut()
            is_logged_in = false
        } catch {
            print("Logout failed: \(error)")
        }
    }

    func current_user_email() -> String {
        return Auth.auth().currentUser?.email ?? "Unknown"
    }
}
