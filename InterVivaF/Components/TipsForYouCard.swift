//
//  TipsForYouCard.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 25/03/25.
//

import SwiftUI

struct TipsForYouCard: View {
    
    @State var imageName: String
    @State var scaleEffect: CGFloat = 1.3
    @State var xOffset: CGFloat = -15
    @State var title: String
    @State var bgColor: Color
    @State var btnColor: Color
    @State var showButton: Bool
    @State var name: String
    @State var position: String
    
    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(title)
                    .font(.title2)
                    .foregroundStyle(.white)
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .multilineTextAlignment(.leading)
                
                
                if showButton {
                    Text("Read more")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundStyle(.white)
                        .padding(.vertical, 8)
                        .padding(.horizontal, 12)
                        .background(btnColor.gradient)
                        .clipShape(.capsule)
                } else {
                    VStack(alignment: .leading) {
                        Rectangle()
                            .fill(.white)
                            .frame(width: ScreenSize.width / 2 ,height: 1)
                        
                        Text(name)
                            .font(.footnote)
                            .fontWeight(.semibold)
                        
                        Text(position)
                            .font(.caption)
                    }
                    .foregroundStyle(.white)
                }

            }
            
            Spacer()
            
            Image(imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 100)
                .scaleEffect(scaleEffect)
                .offset(x: xOffset)
            
        }
        .frame(width: 330 , height: 120)
        .padding()
        .background(
            LinearGradient(
                colors: [bgColor.opacity(0.7), bgColor.opacity(0.8), bgColor.opacity(0.9)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(20)
        .shadow(color: bgColor.opacity(0.4), radius: 8, x: 4, y: 4)
    }
}

#Preview {
    VStack(spacing: 30) {
        TipsForYouCard(
            imageName: "professional1",
            title: "How to find a\nperfect job for you",
            bgColor: .blue,
            btnColor: .yellow,
            showButton: true,
            name: "John Doe",
            position: "Senior Software Engineer"
        )
        
        TipsForYouCard(
            imageName: "professional2",
            title: "How to build the\nstrong profile",
            bgColor: .yellow,
            btnColor: .blue,
            showButton: true,
            name: "Jack thouyt",
            position: "HR at Apple"
        )
        
        TipsForYouCard(
            imageName: "professional3",
            title: "Top 10 most\nsearched skills",
            bgColor: .red,
            btnColor: .yellow,
            showButton: true,
            name: "amily tayle",
            position: "Resource Managemant Officer"
        )
    }
    .padding()
}
