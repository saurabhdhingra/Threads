//
//  ThreadStore.swift
//  Threads
//
//  In-memory data store that makes the whole app functional without a backend.
//  It is deliberately a single ObservableObject with a small, service-like API
//  (feed, like, reply, repost, post) so it can be swapped for a Firebase-backed
//  implementation later — see docs/BACKEND.md.
//

import Foundation
import SwiftUI
import Combine

@MainActor
final class ThreadStore: ObservableObject {
    @Published private(set) var threads: [Thread] = []
    @Published private(set) var replies: [ThreadReply] = []

    let currentUser = User.current
    let users = User.sampleUsers

    init() {
        seed()
    }

    // MARK: - Feed

    /// Threads newest-first.
    var feed: [Thread] {
        threads.sorted { $0.timestamp > $1.timestamp }
    }

    func threads(forOwner uid: String) -> [Thread] {
        feed.filter { $0.ownerUid == uid && $0.repostedBy == nil }
    }

    func replies(for threadId: String) -> [ThreadReply] {
        replies.filter { $0.threadId == threadId }.sorted { $0.timestamp < $1.timestamp }
    }

    func user(_ uid: String) -> User? {
        users.first { $0.id == uid }
    }

    // MARK: - Actions

    func toggleLike(_ thread: Thread) {
        guard let i = threads.firstIndex(where: { $0.id == thread.id }) else { return }
        threads[i].didLike.toggle()
        threads[i].likes += threads[i].didLike ? 1 : -1
    }

    func toggleLikeReply(_ reply: ThreadReply) {
        guard let i = replies.firstIndex(where: { $0.id == reply.id }) else { return }
        replies[i].didLike.toggle()
        replies[i].likes += replies[i].didLike ? 1 : -1
    }

    func addReply(to threadId: String, text: String) {
        let reply = ThreadReply(
            id: UUID().uuidString, threadId: threadId, ownerUid: currentUser.id,
            text: text, timestamp: Date(), user: currentUser
        )
        replies.append(reply)
        if let i = threads.firstIndex(where: { $0.id == threadId }) {
            threads[i].replyCount += 1
        }
    }

    func repost(_ thread: Thread) {
        guard let i = threads.firstIndex(where: { $0.id == thread.id }) else { return }
        threads[i].didRepost.toggle()
        threads[i].repostCount += threads[i].didRepost ? 1 : -1

        if threads[i].didRepost {
            // Surface a repost entry at the top of the feed, attributed to the user.
            var reposted = threads[i]
            reposted = Thread(
                id: UUID().uuidString, ownerUid: thread.ownerUid, caption: thread.caption,
                timestamp: Date(), user: thread.user, likes: thread.likes, didLike: thread.didLike,
                replyCount: thread.replyCount, repostCount: threads[i].repostCount,
                didRepost: true, imageSymbol: thread.imageSymbol, repostedBy: currentUser
            )
            threads.append(reposted)
        } else {
            threads.removeAll { $0.repostedBy?.id == currentUser.id && $0.caption == thread.caption }
        }
    }

    @discardableResult
    func post(caption: String, imageData: Data? = nil) -> Thread {
        let thread = Thread(
            id: UUID().uuidString, ownerUid: currentUser.id, caption: caption,
            timestamp: Date(), user: currentUser, imageData: imageData
        )
        threads.append(thread)
        return thread
    }

    // MARK: - Seed data

    private func seed() {
        let u = User.sampleUsers
        let now = Date()
        func ago(_ s: TimeInterval) -> Date { now.addingTimeInterval(-s) }

        threads = [
            Thread(id: "t1", ownerUid: "u2", caption: "Shipped a new design system today — dark mode finally looks right. Small wins. ✨",
                   timestamp: ago(120), user: u[1], likes: 42, replyCount: 2, repostCount: 4, imageSymbol: "paintpalette.fill"),
            Thread(id: "t2", ownerUid: "u3", caption: "Hot take: the best debugging tool is a good night's sleep.",
                   timestamp: ago(900), user: u[2], likes: 128, replyCount: 1, repostCount: 11),
            Thread(id: "t3", ownerUid: "u4", caption: "SwiftUI tip: reach for @Observable before you reach for Combine. Your future self will thank you.",
                   timestamp: ago(3600), user: u[3], likes: 76, replyCount: 1, repostCount: 6, imageSymbol: "swift"),
            Thread(id: "t4", ownerUid: "u1", caption: "Rebuilt this Threads clone from an empty scaffold — likes, comments, reposts and media all work now.",
                   timestamp: ago(7200), user: u[0], likes: 15, replyCount: 1, repostCount: 2),
        ]

        replies = [
            ThreadReply(id: "r1", threadId: "t1", ownerUid: "u3", text: "This looks clean! What did you use for the tokens?", timestamp: ago(90), user: u[2], likes: 3),
            ThreadReply(id: "r2", threadId: "t1", ownerUid: "u4", text: "The contrast is 👌", timestamp: ago(60), user: u[3], likes: 1),
            ThreadReply(id: "r3", threadId: "t2", ownerUid: "u1", text: "Underrated and completely true.", timestamp: ago(600), user: u[0], likes: 8),
            ThreadReply(id: "r4", threadId: "t3", ownerUid: "u1", text: "Been doing exactly this. No regrets.", timestamp: ago(1800), user: u[0], likes: 5),
            ThreadReply(id: "r5", threadId: "t4", ownerUid: "u2", text: "The repost banner is a nice touch 🙌", timestamp: ago(3600), user: u[1], likes: 2),
        ]
    }
}
