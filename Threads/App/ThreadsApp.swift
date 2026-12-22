//
//  ThreadsApp.swift
//  Threads
//

import SwiftUI

@main
struct ThreadsApp: App {
    @StateObject private var store = ThreadStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
