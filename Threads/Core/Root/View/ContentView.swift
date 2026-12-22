//
//  ContentView.swift
//  Threads
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ThreadsTabView()
    }
}

#Preview {
    ContentView().environmentObject(ThreadStore())
}
