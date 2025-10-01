//
//  ThreadCell.swift
//  Threads
//
//  Created by Saurabh Dhingra on 29/09/25.
//

import SwiftUI

struct ThreadCell: View {
    let thread: Thread
    
    var body: some View {
        VStack{
            HStack(alignment: .top, spacing: 12){
                CircularProfileImageView(user : thread.user, size: .small)
                
                VStack(alignment: .leading, spacing: 4){
                    HStack{
                        Text(thread.user?.username ?? "")
                            .font(.footnote)
                            .fontWeight(.semibold)
                        
                        Spacer()
                        
                        Text(thread.timestamp.timestampString()).font(.caption)
                            .foregroundStyle(Color(.systemGray3))
                        
                        Button{
                            
                        } label : {
                            Image(systemName: "ellipsis")
                                .foregroundStyle(Color(.systemGray3))
                        }
                    }
                    
            
                    Text(thread.caption)
                        .font(.footnote)
                        .multilineTextAlignment(.leading)
                    
                    HStack{
                        Button{
                            
                        } label : {
                            Image(systemName: "heart")
                                .foregroundStyle(Color(.systemGray3))
                        }
                        
                        Button{
                            
                        } label : {
                            Image(systemName: "bubble.right")
                                .foregroundStyle(Color(.systemGray3))
                        }
                        
                        Button{
                            
                        } label : {
                            Image(systemName: "arrow.rectanglepath")
                                .foregroundStyle(Color(.systemGray3))
                        }
                        
                        Button{
                            
                        } label : {
                            Image(systemName: "paperplane")
                                .foregroundStyle(Color(.systemGray3))
                        }
                    }.padding(.vertical, 8)
                }
            }
            Divider()
        }
        .padding()
    }
}
