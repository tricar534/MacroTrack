//
//  UserAccount.swift
//  MacroTrack
//
//  Created by Tristan carreon on 12/1/26.
//
import Foundation

// Represents a local user account
struct UserAccount: Codable, Identifiable, Equatable {
    
    // MARK: - Account Properties
    
    // Unique ID for each user
    var id = UUID()
    
    // Registered username
    let username: String
    
    // Password used for local account authentication
    let password: String
}
