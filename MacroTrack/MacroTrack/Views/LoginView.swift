//
//  LoginView.swift
//  MacroTrack
//
//  Created by Tristan carreon on 12/1/26.
//  Reused code from Lab 7
//
import SwiftUI

struct LoginView: View {

    // Stores all registered users.
    @AppStorage("usersData")
    private var usersData: Data = Data()

    // Stores the currently logged-in user.
    @AppStorage("currentUsername")
    private var currentUsername = ""

    @AppStorage("isLoggedIn")
    private var isLoggedIn = false

    // Temporary input.
    @State private var username = ""
    @State private var password = ""
    @State private var isRegisterMode = false
    @State private var message = ""

    // Convert stored Data into an array of users.
    private var users: [UserAccount] {

        get {

            guard !usersData.isEmpty,
                  let decoded = try? JSONDecoder().decode(
                    [UserAccount].self,
                    from: usersData
                  )
            else {
                return []
            }

            return decoded
        }

        nonmutating set {

            if let data = try? JSONEncoder().encode(newValue) {
                usersData = data
            }
        }
    }

    var body: some View {

        NavigationStack {

            ZStack {

                // Background matching MacroTrack
                LinearGradient(
                    colors: [
                        Color(red: 0.51, green: 0.80, blue: 0.65),
                        Color(red: 0.84, green: 0.93, blue: 0.87)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 20) {

                    Text("MacroTrack")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(Color(red: 0.12, green: 0.30, blue: 0.26))

                    if isLoggedIn {

                        Text("Welcome, \(currentUsername)!")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundStyle(.white)

                        Button("Log Out") {
                            logout()
                        }
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.red)
                        .foregroundStyle(.white)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 12)
                        )

                    } else {

                        Picker(
                            "Account Mode",
                            selection: $isRegisterMode
                        ) {
                            Text("Log In").tag(false)
                            Text("Register").tag(true)
                        }
                        .pickerStyle(.segmented)

                        TextField(
                            "Username",
                            text: $username
                        )
                        .padding()
                        .background(.white)
                        .foregroundStyle(.black)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 10)
                        )
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()

                        SecureField(
                            "Password",
                            text: $password
                        )
                        .padding()
                        .background(.white)
                        .foregroundStyle(.black)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 10)
                        )

                        Button(
                            isRegisterMode
                            ? "Register"
                            : "Log In"
                        ) {

                            if isRegisterMode {
                                register()
                            } else {
                                login()
                            }
                        }
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.black.opacity(0.8))
                        .foregroundStyle(.white)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 12)
                        )
                    }

                    if !message.isEmpty {

                        Text(message)
                            .foregroundStyle(.white)
                            .multilineTextAlignment(.center)
                    }

                    Text(
                        "For this Project, accounts are stored locally."
                    )
                    .font(.caption)
                    .foregroundStyle(Color(red: 0.25, green: 0.40, blue: 0.34))
                    .multilineTextAlignment(.center)
                }
                .padding()
            }
            // Hide the navigation title on the login screen
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    // MARK: Register

    private func register() {

        let trimmedUsername =
            username.trimmingCharacters(in: .whitespaces)

        guard !trimmedUsername.isEmpty,
              !password.isEmpty
        else {

            message =
                "Please enter a username and password."

            return
        }

        // Do not allow duplicate usernames.
        if users.contains(where: {
            $0.username.lowercased() ==
            trimmedUsername.lowercased()
        }) {

            message = "Username already exists."
            return
        }

        var currentUsers = users

        currentUsers.append(
            UserAccount(
                username: trimmedUsername,
                password: password
            )
        )

        users = currentUsers

        currentUsername = trimmedUsername
        isLoggedIn = true

        message = "Registration successful."

        username = ""
        password = ""
    }

    // MARK: Login

    private func login() {

        let trimmedUsername =
            username.trimmingCharacters(in: .whitespaces)

        guard !trimmedUsername.isEmpty,
              !password.isEmpty
        else {

            message =
                "Please enter a username and password."

            return
        }

        let matchingUser = users.first { user in

            user.username.lowercased() ==
            trimmedUsername.lowercased()
            &&
            user.password == password
        }

        if let matchingUser {

            currentUsername = matchingUser.username
            isLoggedIn = true

            message = "Login successful."

            username = ""
            password = ""

        } else {

            message =
                "Invalid username or password."
        }
    }

    // MARK: Logout

    private func logout() {

        isLoggedIn = false
        currentUsername = ""

        message = "You have been logged out."
    }
}

#Preview {
    LoginView()
}

