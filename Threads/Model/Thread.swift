//
//  Thread.swift
//  Threads
//
//  The core post model. Named `Thread` to match the app's domain; within this
//  module it shadows Foundation.Thread (which this app never uses directly).
//

import Foundation

struct Thread: Identifiable, Hashable {
    let id: String
    let ownerUid: String
    var caption: String
    let timestamp: Date
    var user: User?

    // Engagement
    var likes: Int = 0
    var didLike: Bool = false
    var replyCount: Int = 0
    var repostCount: Int = 0
    var didRepost: Bool = false

    /// Optional media — an SF Symbol name used as demo imagery for the seeded feed.
    var imageSymbol: String?

    /// A real attached photo (from the composer's photo picker). Swap for a
    /// storage URL when wiring Firebase.
    var imageData: Data?

    /// If this feed entry is a repost, who reposted it (shown as a banner).
    var repostedBy: User?
}

struct ThreadReply: Identifiable, Hashable {
    let id: String
    let threadId: String
    let ownerUid: String
    var text: String
    let timestamp: Date
    var user: User?
    var likes: Int = 0
    var didLike: Bool = false
}
