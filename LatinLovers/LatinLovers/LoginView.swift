//
//  LoginView.swift
//  LatinLovers
//

import SwiftUI
import FirebaseAuth

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var alertMessage = ""
    @State private var alertIsPresented = false

    var body: some View {
        VStack(spacing: 16) {
            Image(ImageName.logo.rawValue)
                .resizable()
                .scaledToFit()
                .frame(width: 180)
                .clipShape(.rect(cornerRadius: 24))
                .shadow(radius: 10)

            Text("RADIO LATINLOVERS")
                .font(.custom(Brand.fontName, size: 34))
                .bold()
                .minimumScaleFactor(0.5)
                .lineLimit(1)

            Text("The voice of Latin music in Italy")
                .font(.headline)
                .foregroundStyle(.secondary)

            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

            SecureField("Password (6+ characters)", text: $password)
                .textFieldStyle(.roundedBorder)

            HStack {
                Button("Sign Up", systemImage: "person.badge.plus") {
                    signUp()
                }

                Button("Log In", systemImage: "arrow.right.circle") {
                    logIn()
                }
            }
            .buttonStyle(.glassProminent)
            .tint(Brand.red)
            .disabled(email.isEmpty || password.count < 6)
        }
        .padding()
        .alert(alertMessage, isPresented: $alertIsPresented) {
            Button("OK", role: .cancel) { }
        }
    }

    func signUp() {
        Task {
            do {
                let _ = try await Auth.auth().createUser(withEmail: email, password: password)
            } catch {
                print("😡 ERROR: Could not sign up \(email). \(error.localizedDescription)")
                alertMessage = error.localizedDescription
                alertIsPresented = true
            }
        }
    }

    func logIn() {
        Task {
            do {
                let _ = try await Auth.auth().signIn(withEmail: email, password: password)
            } catch {
                print("😡 ERROR: Could not log in \(email). \(error.localizedDescription)")
                alertMessage = error.localizedDescription
                alertIsPresented = true
            }
        }
    }
}

#Preview {
    LoginView()
}
