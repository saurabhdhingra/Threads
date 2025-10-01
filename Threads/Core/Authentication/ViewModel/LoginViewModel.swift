//
//  LoginViewModlel.swift
//  Threads
//
//  Created by Saurabh Dhingra on 30/09/25.
//

import Foundation

import Combine

class RegistrationViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""

    
    @MainActor
    func createUser() async throws {
        try await AuthService.shared.login(
            withEmail: email,
            password: password,
        )
    }
}
