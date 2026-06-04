//
//  VideoCallCard.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 12/02/25.
//

import SwiftUI

struct VideoCallCard: View {
    
    @State var title: String = "Computer Network"
    @State var topic: String = "Computer Science"
    @State var totalOnline: Int = 34
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("\(title)")
                .font(.title3)
                .fontWeight(.semibold)
            
            Text("\(topic)")
                .foregroundStyle(.white)
                .fontWeight(.medium)
                .font(.caption)
                .padding(.horizontal, 5)
                .padding(.vertical, 3)
                .background(.gray.opacity(0.4))
                .cornerRadius(10)
            
            HStack {
                Spacer()
                
                ZStack(alignment: .center) {
                    Circle()
                        .fill(.green.opacity(0.3))
                        .frame(width: 12, height: 12)
                    
                    Circle()
                        .fill(.green.opacity(0.9))
                        .frame(width: 6, height: 6)
                }
                
                Text("\(totalOnline) online")
                    .font(.footnote)
                    .fontWeight(.medium)
            }
        }
        .padding(.horizontal)
        .padding(.vertical)
        .background(.white)
        .cornerRadius(10)
        .shadow(color: .gray.opacity(0.1), radius: 5, x: 2, y: 6)
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.1).ignoresSafeArea()
        VideoCallCard()
            .padding()
    }
}
