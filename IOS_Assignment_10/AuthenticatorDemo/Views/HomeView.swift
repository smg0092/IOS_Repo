//
//  HomeView.swift
//  AuthenticatorDemo

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var auth_view_model: AuthViewModel

    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {
                Text("Welcome")
                    .font(.largeTitle)
                    .bold()

                Text("You are logged in as:")
                    .font(.subheadline)

                Text(auth_view_model.current_user_email())
                    .font(.body)
                    .foregroundColor(.blue)

                Button(action: {
                    auth_view_model.log_out()
                })
                
                    {
                        Text("Log Out")
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.red)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }

                Spacer()
            }
            .padding()
        }
    }
}
