//
//  LoginView.swift
//  AuthenticatorDemo
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var auth_view_model: AuthViewModel

    @State private var email: String = ""
    @State private var password: String = ""
    @State private var show_signup: Bool = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 25) {
                Text("Log In")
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

                if let error = auth_view_model.login_error {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.caption)
                        .multilineTextAlignment(.center)
                }

                Button(action: {
                    auth_view_model.log_in(email: email, password: password)
                })
                
                    {
                        Text("Log In")
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(8)
                    }

                Button("Don't have an account? Sign up") {
                    show_signup = true
                }
                
                .font(.footnote)
                .padding(.top, 8)

                Spacer()
            }
            .padding()
            .navigationDestination(isPresented: $show_signup) {
                SignupView()
            }
        }
    }
}
