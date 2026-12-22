//
//  ExploreView.swift
//  Threads
//

import SwiftUI

struct ExploreView: View {
    @EnvironmentObject private var store: ThreadStore
    @State private var search = ""

    private var results: [User] {
        search.isEmpty ? store.users
            : store.users.filter {
                $0.username.localizedCaseInsensitiveContains(search)
                || $0.fullname.localizedCaseInsensitiveContains(search)
            }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 0) {
                    ForEach(results) { user in
                        HStack(spacing: 12) {
                            CircularProfileImageView(user: user, size: .small)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(user.username).font(.subheadline).fontWeight(.semibold)
                                Text(user.fullname).font(.caption).foregroundStyle(Color(.systemGray))
                                Text(user.bio).font(.caption).foregroundStyle(Color(.systemGray)).lineLimit(1)
                            }
                            Spacer()
                            Text("Follow")
                                .font(.caption).fontWeight(.semibold)
                                .padding(.horizontal, 16).padding(.vertical, 7)
                                .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color(.systemGray4)))
                        }
                        .padding(.horizontal).padding(.vertical, 10)
                        Divider().padding(.leading, 68)
                    }
                }
            }
            .searchable(text: $search, prompt: "Search")
            .navigationTitle("Search")
        }
    }
}
