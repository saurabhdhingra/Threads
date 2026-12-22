//
//  ActivityView.swift
//  Threads
//

import SwiftUI

struct ActivityView: View {
    @EnvironmentObject private var store: ThreadStore

    // Replies on the current user's threads = their activity.
    private var myThreadIds: Set<String> {
        Set(store.threads.filter { $0.ownerUid == store.currentUser.id }.map(\.id))
    }
    private var activity: [ThreadReply] {
        store.replies.filter { myThreadIds.contains($0.threadId) }
            .sorted { $0.timestamp > $1.timestamp }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 0) {
                    if activity.isEmpty {
                        Text("No activity yet.")
                            .foregroundStyle(Color(.systemGray))
                            .padding(.top, 60)
                    }
                    ForEach(activity) { reply in
                        HStack(alignment: .top, spacing: 12) {
                            ZStack(alignment: .bottomTrailing) {
                                CircularProfileImageView(user: reply.user, size: .small)
                                Image(systemName: "bubble.right.fill")
                                    .font(.caption2).foregroundStyle(.blue)
                                    .padding(3).background(Circle().fill(Color(.systemBackground)))
                            }
                            VStack(alignment: .leading, spacing: 2) {
                                HStack {
                                    Text(reply.user?.username ?? "").font(.subheadline).fontWeight(.semibold)
                                    Text(reply.timestamp.timestampString()).font(.caption).foregroundStyle(Color(.systemGray3))
                                }
                                Text("replied: \(reply.text)").font(.subheadline).foregroundStyle(Color(.systemGray))
                                    .lineLimit(2)
                            }
                            Spacer()
                        }
                        .padding(.horizontal).padding(.vertical, 10)
                        Divider().padding(.leading, 68)
                    }
                }
            }
            .navigationTitle("Activity")
        }
    }
}
