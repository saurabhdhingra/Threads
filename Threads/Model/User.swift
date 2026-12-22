//
//  User.swift
//  Threads
//

import Foundation

struct User: Identifiable, Hashable, Codable {
    let id: String
    var username: String
    var fullname: String
    var bio: String
    /// SF Symbol name used as a demo avatar (swap for a real image URL with Firebase).
    var avatarSymbol: String
    var isFollowed: Bool = false
}

extension User {
    static let sampleUsers: [User] = [
        User(id: "u1", username: "saurabh", fullname: "Saurabh Dhingra",
             bio: "Building things. Mobile @ Apna Mart.", avatarSymbol: "person.crop.circle.fill"),
        User(id: "u2", username: "ananya.r", fullname: "Ananya Rao",
             bio: "Designer. Coffee. Trails.", avatarSymbol: "sparkles"),
        User(id: "u3", username: "devkamal", fullname: "Dev Kamal",
             bio: "iOS + backend. Cricket on weekends.", avatarSymbol: "bolt.circle.fill"),
        User(id: "u4", username: "mira_codes", fullname: "Mira Shah",
             bio: "SwiftUI enthusiast 🧡", avatarSymbol: "swift"),
    ]

    static var current: User { sampleUsers[0] }
}
