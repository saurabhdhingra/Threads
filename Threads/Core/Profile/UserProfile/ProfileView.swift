//
//  ProfileView.swift
//  Threads
//
//  Created by Saurabh Dhingra on 29/09/25.
//

import SwiftUI

struct ProfileView: View {
    let user: User

    var body: some View {

        ScrollView(showsIndicators: false) {
            VStack(spacing: 20) {
                ProfileHeaderView(user: user)

                Button {

                } label: {
                    Text("Follow")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .frame(width: 375, height: 32)
                        .background(.black)
                        .cornerRadius(8)
                }

                UserContentList()
            }
        }
       
        .padding(.horizontal)
    }
}
