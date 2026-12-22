//
//  ThreadCell.swift
//  Threads
//

import SwiftUI
import UIKit

struct ThreadCell: View {
    let thread: Thread
    @EnvironmentObject private var store: ThreadStore

    var body: some View {
        VStack(spacing: 0) {
            // Repost banner
            if let reposter = thread.repostedBy {
                HStack(spacing: 6) {
                    Image(systemName: "arrow.2.squarepath")
                        .font(.caption2)
                    Text("\(reposter.username) reposted")
                        .font(.caption)
                }
                .foregroundStyle(Color(.systemGray))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.leading, 52)
                .padding(.bottom, 4)
            }

            HStack(alignment: .top, spacing: 12) {
                CircularProfileImageView(user: thread.user, size: .small)

                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(thread.user?.username ?? "")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        Spacer()
                        Text(thread.timestamp.timestampString())
                            .font(.caption)
                            .foregroundStyle(Color(.systemGray3))
                        Button { } label: {
                            Image(systemName: "ellipsis").foregroundStyle(Color(.systemGray3))
                        }
                    }

                    if !thread.caption.isEmpty {
                        Text(thread.caption)
                            .font(.subheadline)
                            .multilineTextAlignment(.leading)
                            .fixedSize(horizontal: false, vertical: true)
                    }

                    if let data = thread.imageData, let uiImage = UIImage(data: data) {
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFill()
                            .frame(maxWidth: .infinity)
                            .frame(height: 220)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                            .padding(.top, 2)
                    } else if let symbol = thread.imageSymbol {
                        ZStack {
                            RoundedRectangle(cornerRadius: 14)
                                .fill(Color(.systemGray6))
                            Image(systemName: symbol)
                                .font(.system(size: 54))
                                .foregroundStyle(Color(.systemGray2))
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 170)
                        .padding(.top, 2)
                    }

                    // Action row
                    HStack(spacing: 18) {
                        Button {
                            store.toggleLike(thread)
                        } label: {
                            Image(systemName: thread.didLike ? "heart.fill" : "heart")
                                .foregroundStyle(thread.didLike ? .red : Color(.systemGray))
                        }
                        Image(systemName: "bubble.right").foregroundStyle(Color(.systemGray))
                        Button {
                            store.repost(thread)
                        } label: {
                            Image(systemName: "arrow.2.squarepath")
                                .foregroundStyle(thread.didRepost ? .green : Color(.systemGray))
                        }
                        Image(systemName: "paperplane").foregroundStyle(Color(.systemGray))
                        Spacer()
                    }
                    .font(.subheadline)
                    .padding(.top, 2)

                    // Counts
                    if thread.replyCount > 0 || thread.likes > 0 {
                        Text(countsText)
                            .font(.caption)
                            .foregroundStyle(Color(.systemGray))
                    }
                }
            }

            Divider().padding(.top, 10)
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
    }

    private var countsText: String {
        var parts: [String] = []
        if thread.replyCount > 0 { parts.append("\(thread.replyCount) repl\(thread.replyCount == 1 ? "y" : "ies")") }
        if thread.likes > 0 { parts.append("\(thread.likes) like\(thread.likes == 1 ? "" : "s")") }
        return parts.joined(separator: " · ")
    }
}
