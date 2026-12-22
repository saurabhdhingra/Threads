//
//  AuthService.swift
//  Threads
//
//  Minimal auth facade. The app currently runs against the in-memory ThreadStore
//  and opens straight to the feed, so this is a stub ready to be backed by
//  Firebase Auth later (see docs/BACKEND.md).
//

import Foundation

final class AuthService {
    static let shared = AuthService()
    private init() {}

    func login(withEmail email: String, password: String) async throws {
        // TODO: wire Firebase Auth. No-op for the in-memory demo.
    }

    func register(withEmail email: String, password: String,
                  fullname: String, username: String) async throws {
        // TODO: wire Firebase Auth. No-op for the in-memory demo.
    }

    func signOut() {
        // TODO: wire Firebase Auth sign-out.
    }
}
