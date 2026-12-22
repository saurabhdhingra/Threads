//
//  ThreadsTabView.swift
//  Threads
//

import SwiftUI

struct ThreadsTabView: View {
    @State private var selectedTab = 0
    @State private var previousTab = 0
    @State private var showComposer = false

    var body: some View {
        TabView(selection: $selectedTab) {
            FeedView()
                .tabItem { Image(systemName: selectedTab == 0 ? "house.fill" : "house") }
                .tag(0)

            ExploreView()
                .tabItem { Image(systemName: "magnifyingglass") }
                .tag(1)

            // The "+" tab presents the composer as a sheet instead of switching.
            Color.clear
                .tabItem { Image(systemName: "plus") }
                .tag(2)

            ActivityView()
                .tabItem { Image(systemName: selectedTab == 3 ? "heart.fill" : "heart") }
                .tag(3)

            CurrentUserProfileView()
                .tabItem { Image(systemName: selectedTab == 4 ? "person.fill" : "person") }
                .tag(4)
        }
        .tint(.primary)
        .onChange(of: selectedTab) { oldValue, newValue in
            if newValue == 2 {
                showComposer = true
                selectedTab = previousTab
            } else {
                previousTab = newValue
            }
        }
        .sheet(isPresented: $showComposer) {
            ThreadCreationView()
        }
    }
}
