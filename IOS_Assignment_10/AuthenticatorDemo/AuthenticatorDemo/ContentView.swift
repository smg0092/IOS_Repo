//
//  ContentView.swift
//  AuthenticatorDemo

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var auth_view_model: AuthViewModel

    var body: some View {
        Group {
            if auth_view_model.is_logged_in {
                HomeView()
            } else {
                LoginView()
            }
        }
    }
}
