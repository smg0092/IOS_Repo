//
//  SignupView.swift
//  AuthenticatorDemo
//
//

import SwiftUI

struct SignupView: View {
    @EnvironmentObject var auth_view_model: AuthViewModel

    @State private var email: String = ""
    @State private var password: String = ""
    @State private var show_login: Bool = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {
                Text("Sign Up")
                    .font(.largeTitle)
                    .bold()

                TextField("Email", text: $email)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                    .autocorrectionDisabled(true)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(8)

                SecureField("Password", text: $password)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(8)

                if let error = auth_view_model.signup_error {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.caption)
                        .multilineTextAlignment(.center)
                }

                Button(action: {
                    auth_view_model.sign_up(email: email, password: password)
                })
                
                    {
                        Text("Sign Up")
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.green)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }

                Button("Already have an account? Log in") {
                    show_login = true
                }
                .font(.footnote)
                .padding(.top, 8)

                Spacer()
            }
            .padding()
            .navigationDestination(isPresented: $show_login) {
                LoginView()
            }
        }
    }
}
