//
//  SmallSubjectCard.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 15/01/25.
//

import SwiftUI

struct SmallSubjectCard: View {
    
    var subjectTitle: String = "Cell Membranes"
    var count : Int = 49
    var cardType : String = "flashcard"
    var internalTopic : String? = "from Microbiology"
    var topic : String? = "Biology"
    var totalViewed : Int = 34
    var onEllipsisPressed : (() -> Void)? = nil
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(subjectTitle)
                .font(.title3)
                .fontWeight(.semibold)
                .multilineTextAlignment(.leading)
            
            HStack {
                Text("\(count) ") +
                Text(cardType)
                
                if internalTopic != nil {
                    Text(".")
                        .offset(y: -4)
                    
                    Text(internalTopic ?? "No Internal Topic Detected")
                }
            }
            .font(.footnote)
            .foregroundStyle(.black.opacity(0.4))
            
            HStack {
                if topic != nil {
                    Text(topic ?? "No Topic Detected")
                        .font(.caption2)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(.gray.opacity(0.15))
                        .cornerRadius(3)
                }
                
                Spacer()
                
                Text("\(totalViewed)")
                    .font(.footnote)
                
                Image(systemName: "globe")
                
                Image(systemName: "ellipsis")
                    .rotationEffect(Angle(degrees: 90))
                    .padding(.leading, 6)
                    .padding(.horizontal, 1)
                    .padding(.vertical, 10)
                    .background(.black.opacity(0.001))
                    .onTapGesture {
                        onEllipsisPressed?()
                    }
            }
            .foregroundStyle(.black.opacity(0.7))
        }
        .padding()
        .background(.white)
        .cornerRadius(6)
    }
}

#Preview {
    ZStack {
        
        Color.gray.opacity(0.2).ignoresSafeArea()
        
        SmallSubjectCard()
            .padding()
    }
}
