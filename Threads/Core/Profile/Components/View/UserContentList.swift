//
//  UserContentList.swift
//  Threads
//
//  Created by Saurabh Dhingra on 30/09/25.
//

import SwiftUI

struct UserContentList: View {
    @State private var selectedFilter: ProfileThreadFilter = .allCases.first!
    @Namespace var animation

    var body: some View {
        GeometryReader { geometry in

            let filterCount = CGFloat(ProfileThreadFilter.allCases.count)
            let filterBarWidth = geometry.size.width / filterCount - 5
            
            VStack {
                HStack {
                    ForEach(ProfileThreadFilter.allCases) { filter in
                        VStack {
                            Text(filter.title)
                                .font(.subheadline)
                                .fontWeight(
                                    selectedFilter == filter
                                        ? .semibold : .regular
                                )

                            if selectedFilter == filter {
                                Rectangle()
                                    .foregroundStyle(.black)
                                    .frame(
                                        width: filterBarWidth,
                                        height: 1
                                    )
                                    .matchedGeometryEffect(
                                        id: "item",
                                        in: animation
                                    )
                            } else {
                                Rectangle()
                                    .foregroundStyle(.clear)
                                    .frame(
                                        width: filterBarWidth,
                                        height: 1
                                    )
                            }
                        }.onTapGesture {
                            withAnimation(.spring()) {
                                selectedFilter = filter
                            }
                        }
                    }
                }

//                LazyVStack {
//                    ForEach(0...10, id: \.self) { thread in
//                        ThreadCell()
//                    }
//                }
            }
            .padding(.vertical, 8)

        }
    }
}
