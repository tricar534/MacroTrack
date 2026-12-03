//
//  LoginView.swift
//  MacroTrack
//
//  Created by Tristan carreon on 12/1/26.
//  Reused code from Lab 7
//
import SwiftUI

struct LoginView: View {
    
    // MARK: - Properties

    // Detect the current system appearance
    @Environment(\.colorScheme) var colorScheme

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

    // MARK: - User Data Persistence
    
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
    
    // MARK: - User Interface

    var body: some View {

        NavigationStack {

            ZStack {

                // MARK: - Background

                LinearGradient(
                    colors: colorScheme == .dark
                    ? [
                        Color(red: 0.06, green: 0.12, blue: 0.10),
                        Color(red: 0.12, green: 0.22, blue: 0.17)
                    ]
                    : [
                        Color(red: 0.44, green: 0.74, blue: 0.57),
                        Color(red: 0.77, green: 0.91, blue: 0.82)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 20) {
                    
                    // MARK: - App Heading
                    
                    Text("MacroTrack")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(
                            colorScheme == .dark
                            ? Color.white
                            : Color(red: 0.12, green: 0.30, blue: 0.26)
                        )
                    
                    // MARK: - Account Mode Selection
                    Picker(
                        "Account Mode",
                        selection: $isRegisterMode
                    ) {
                        Text("Log In").tag(false)
                        Text("Register").tag(true)
                    }
                    .pickerStyle(.segmented)
                    
                    // MARK: - Login and Registration Inputs
                    TextField(
                        "Username",
                        text: $username
                    )
                    .padding()
                    .background(Color(.secondarySystemGroupedBackground))
                    .foregroundStyle(.primary)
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
                    .background(Color(.secondarySystemGroupedBackground))
                    .foregroundStyle(.primary)
                    .clipShape(
                        RoundedRectangle(cornerRadius: 10)
                    )
                    
                    
                    // MARK: - Login and Registration Button
                    
                    Button {
                        
                        // Register a new user or log in an existing user
                        if isRegisterMode {
                            register()
                        } else {
                            login()
                        }
                        
                    } label: {
                        
                        // Display the correct button title
                        Text(isRegisterMode ? "Register" : "Log In")
                            .font(.headline)
                        
                        // Expand the button's tappable area
                            .frame(maxWidth: .infinity)
                            .padding()
                        
                        // Keep the existing button appearance
                            .background(Color(red: 0.18, green: 0.45, blue: 0.32))
                            .foregroundStyle(.white)
                            .clipShape(
                                RoundedRectangle(cornerRadius: 12)
                            )
                        
                        // Make the entire rounded rectangle tappable
                            .contentShape(
                                RoundedRectangle(cornerRadius: 12)
                            )
                    }
                    .buttonStyle(.plain)
                    
                    // Display login or registration messages
                    if !message.isEmpty {
                        
                        Text(message)
                            .foregroundStyle(.primary)
                            .font(.subheadline)
                            .multilineTextAlignment(.center)
                    }
                    
                    Text(
                        "For this Project, accounts are stored locally."
                    )
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                }
                .padding()
            }
            // Hide the navigation title on the login screen
            .toolbar(.hidden, for: .navigationBar)
        }
    }

    // MARK: - Register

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

        // Check if the username already exists
        if users.contains(where: { user in
            user.username.lowercased() ==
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

    // MARK: - Login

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
}

// MARK: - Preview
#Preview {
    LoginView()
}

