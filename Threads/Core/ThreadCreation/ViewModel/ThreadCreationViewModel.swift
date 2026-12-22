//
//  ThreadCreationViewModel.swift
//  Threads
//
//  The composer drives the ThreadStore directly; this view model is kept as a
//  small holder for draft state should the composer grow.
//

import Foundation
import Combine

@MainActor
final class ThreadCreationViewModel: ObservableObject {
    @Published var caption: String = ""
    @Published var imageData: Data?

    var canPost: Bool {
        !caption.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || imageData != nil
    }
}
