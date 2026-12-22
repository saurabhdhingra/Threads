//
//  ThreadCreationView.swift
//  Threads
//

import SwiftUI
import PhotosUI

struct ThreadCreationView: View {
    @EnvironmentObject private var store: ThreadStore
    @Environment(\.dismiss) private var dismiss

    @State private var caption = ""
    @State private var pickedItem: PhotosPickerItem?
    @State private var imageData: Data?

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 12) {
                HStack(alignment: .top, spacing: 12) {
                    CircularProfileImageView(user: store.currentUser, size: .small)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(store.currentUser.username).font(.subheadline).fontWeight(.semibold)
                        TextField("Start a thread…", text: $caption, axis: .vertical)
                            .textFieldStyle(.plain)
                            .lineLimit(2...8)

                        if let imageData, let uiImage = UIImage(data: imageData) {
                            ZStack(alignment: .topTrailing) {
                                Image(uiImage: uiImage)
                                    .resizable().scaledToFill()
                                    .frame(maxWidth: .infinity).frame(height: 220)
                                    .clipShape(RoundedRectangle(cornerRadius: 14))
                                Button {
                                    self.imageData = nil; self.pickedItem = nil
                                } label: {
                                    Image(systemName: "xmark.circle.fill")
                                        .foregroundStyle(.white, .black.opacity(0.5))
                                        .font(.title2).padding(8)
                                }
                            }
                        }

                        PhotosPicker(selection: $pickedItem, matching: .images) {
                            Image(systemName: "paperclip")
                                .foregroundStyle(Color(.systemGray))
                                .padding(.top, 4)
                        }
                    }
                }
                Spacer()
            }
            .padding()
            .onChange(of: pickedItem) { _, item in
                guard let item else { return }
                Task {
                    if let data = try? await item.loadTransferable(type: Data.self) {
                        imageData = data
                    }
                }
            }
            .navigationTitle("New Thread")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Post") {
                        store.post(caption: caption.trimmingCharacters(in: .whitespacesAndNewlines),
                                   imageData: imageData)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                    .disabled(caption.trimmingCharacters(in: .whitespaces).isEmpty && imageData == nil)
                }
            }
        }
    }
}
