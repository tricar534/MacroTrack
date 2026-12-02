//
//  UserAccount.swift
//  MacroTrack
//
//  Created by Tristan carreon on 12/1/26.
//
import Foundation

// Represents a local user account
struct UserAccount: Codable, Identifiable, Equatable {

    // Unique ID for each user
    var id = UUID()

    // User login information
    let username: String
    let password: String
}

