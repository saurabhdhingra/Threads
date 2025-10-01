//
//  EditProfileViewModel.swift
//  Threads
//
//  Created by Saurabh Dhingra on 01/10/25.
//

import Foundation
import PhotosUI
import SwiftUI
import Combine

class EditProfileViewModel: ObservableObject {
    @Published var selectedItem: PhotosPickerItem? {
        didSet { Task { await loadImage()}}
    }
    @Published var profileImage: Image?
    
    func updateUserData() async throws{
        print("DEBUG : Update user data")
    }
    
    @MainActor
    private func loadImage() async {
        guard let item = selectedItem else { return }
        
        guard let data = try? await item.loadTransferable(type: Data.self) else { return }
        guard let uiImage = UIImage(data: data) else { return }
        self.profileImage = Image(uiImage: uiImage)
    }
}
