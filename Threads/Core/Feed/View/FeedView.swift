//
//  FeedView.swift
//  Threads
//

import SwiftUI

struct FeedView: View {
    @EnvironmentObject private var store: ThreadStore

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 0) {
                    ForEach(store.feed) { thread in
                        NavigationLink(value: thread) {
                            ThreadCell(thread: thread)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .navigationDestination(for: Thread.self) { thread in
                ThreadDetailView(threadId: thread.id)
            }
            .navigationTitle("")
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Image(systemName: "number.square.fill")
                        .font(.title2)
                        .foregroundStyle(.primary)
                }
            }
            .refreshable { }
        }
    }
}
