//
//  ThreadDetailView.swift
//  Threads
//
//  A single thread with its replies (comments) and an inline reply composer.
//

import SwiftUI

struct ThreadDetailView: View {
    let threadId: String
    @EnvironmentObject private var store: ThreadStore
    @State private var replyText = ""
    @FocusState private var composerFocused: Bool

    private var thread: Thread? { store.threads.first { $0.id == threadId } }

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                if let thread {
                    ThreadCell(thread: thread)

                    let replies = store.replies(for: threadId)
                    if !replies.isEmpty {
                        HStack {
                            Text("Replies").font(.subheadline).fontWeight(.semibold)
                            Spacer()
                        }
                        .padding(.horizontal).padding(.top, 8)
                    }

                    ForEach(replies) { reply in
                        ReplyRow(reply: reply)
                    }
                }
            }

            composer
        }
        .navigationTitle("Thread")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var composer: some View {
        HStack(spacing: 10) {
            CircularProfileImageView(user: store.currentUser, size: .xSmall)
            TextField("Reply to thread…", text: $replyText, axis: .vertical)
                .focused($composerFocused)
                .textFieldStyle(.plain)
                .lineLimit(1...4)
            Button {
                let text = replyText.trimmingCharacters(in: .whitespacesAndNewlines)
                guard !text.isEmpty else { return }
                store.addReply(to: threadId, text: text)
                replyText = ""
                composerFocused = false
            } label: {
                Text("Post").fontWeight(.semibold)
            }
            .disabled(replyText.trimmingCharacters(in: .whitespaces).isEmpty)
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(.bar)
        .overlay(Divider(), alignment: .top)
    }
}

struct ReplyRow: View {
    let reply: ThreadReply
    @EnvironmentObject private var store: ThreadStore

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            CircularProfileImageView(user: reply.user, size: .xSmall)
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(reply.user?.username ?? "").font(.caption).fontWeight(.semibold)
                    Text(reply.timestamp.timestampString()).font(.caption2).foregroundStyle(Color(.systemGray3))
                    Spacer()
                }
                Text(reply.text).font(.subheadline).fixedSize(horizontal: false, vertical: true)
                Button {
                    store.toggleLikeReply(reply)
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: reply.didLike ? "heart.fill" : "heart")
                            .foregroundStyle(reply.didLike ? .red : Color(.systemGray))
                        if reply.likes > 0 { Text("\(reply.likes)").foregroundStyle(Color(.systemGray)) }
                    }
                    .font(.caption)
                }
                .padding(.top, 2)
                Divider().padding(.top, 6)
            }
        }
        .padding(.horizontal)
        .padding(.top, 10)
    }
}
