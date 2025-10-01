//
//  UserCell.swift
//  Threads
//
//  Created by Saurabh Dhingra on 30/09/25.
//

import SwiftUI

struct UserCell: View {
    var body: some View {
        HStack {
            CircularProfileImageView(image: "anil")

            VStack(alignment: .leading) {
                Text("dhinadhindha")
                    .fontWeight(.semibold)

                Text("Anil Kapoor")
            }
            .font(.footnote)

            Spacer()

            Text("Follow")
                .font(.subheadline)
                .fontWeight(.semibold)
                .frame(width: 100, height: 32)
                .overlay {
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color(.systemGray4), lineWidth: 1)
                }
        }.padding(.horizontal)
    }
}
