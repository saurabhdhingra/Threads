//
//  TImestamp.swift
//  Threads
//

import Foundation

extension Date {
    /// Short relative time like Threads/Twitter: "12s", "5m", "3h", "2d", "Oct 1".
    func timestampString() -> String {
        let seconds = Date().timeIntervalSince(self)
        if seconds < 60 { return "\(max(1, Int(seconds)))s" }
        let minutes = seconds / 60
        if minutes < 60 { return "\(Int(minutes))m" }
        let hours = minutes / 60
        if hours < 24 { return "\(Int(hours))h" }
        let days = hours / 24
        if days < 7 { return "\(Int(days))d" }
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        return formatter.string(from: self)
    }
}
