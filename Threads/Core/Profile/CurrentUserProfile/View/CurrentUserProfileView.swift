//
//  CurrentUserProfileView.swift
//  Threads
//

import SwiftUI

struct CurrentUserProfileView: View {
    @EnvironmentObject private var store: ThreadStore

    private var user: User { store.currentUser }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(user.fullname).font(.title2).fontWeight(.bold)
                            Text(user.username).font(.subheadline)
                            Text(user.bio).font(.subheadline).padding(.top, 2)
                        }
                        Spacer()
                        CircularProfileImageView(user: user, size: .large)
                    }
                    .padding(.horizontal)

                    HStack(spacing: 12) {
                        profileButton("Edit profile")
                        profileButton("Share profile")
                    }
                    .padding(.horizontal)

                    Divider()

                    Text("Threads").font(.subheadline).fontWeight(.semibold).padding(.horizontal)

                    LazyVStack(spacing: 0) {
                        ForEach(store.threads(forOwner: user.id)) { thread in
                            NavigationLink(value: thread) { ThreadCell(thread: thread) }
                                .buttonStyle(.plain)
                        }
                    }
                }
                .padding(.top)
            }
            .navigationDestination(for: Thread.self) { thread in
                ThreadDetailView(threadId: thread.id)
            }
            .navigationTitle(user.username)
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func profileButton(_ title: String) -> some View {
        Text(title)
            .font(.subheadline).fontWeight(.semibold)
            .frame(maxWidth: .infinity).padding(.vertical, 8)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(.systemGray4)))
    }
}
