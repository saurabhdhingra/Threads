//
//  CircularProfileImageView.swift
//  Threads
//

import SwiftUI

enum ProfileImageSize {
    case xSmall, small, medium, large

    var dimension: CGFloat {
        switch self {
        case .xSmall: return 28
        case .small: return 40
        case .medium: return 48
        case .large: return 80
        }
    }
}

struct CircularProfileImageView: View {
    var user: User?
    var size: ProfileImageSize = .small

    var body: some View {
        Image(systemName: user?.avatarSymbol ?? "person.crop.circle.fill")
            .resizable()
            .scaledToFit()
            .foregroundStyle(Color(.systemGray3))
            .frame(width: size.dimension, height: size.dimension)
            .clipShape(Circle())
            .background(
                Circle().fill(Color(.systemGray6))
            )
            .clipShape(Circle())
    }
}

#Preview {
    CircularProfileImageView(user: .current, size: .large)
}
