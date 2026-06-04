//
//  UpgradePremium.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 24/03/25.
//

import SwiftUI

struct UpgradePremiumCard: View {
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 10) {
                Text("Upgrade Premium!")
                    .font(.title2)
                    .fontWeight(.semibold)
                Text("Enjoy all the benefits")
                    .font(.callout)
                    .fontWeight(.light)
                
                Button {
                    
                } label: {
                    Text("Upgrade")
                        .foregroundStyle(.green)
                        .fontWeight(.medium)
                        .padding(.vertical, 8)
                        .padding(.horizontal)
                        .background(.white)
                        .clipShape(.capsule)
                }
                
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, alignment: .leading)
            
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(.green)
        .cornerRadius(10)
        .overlay (
            Image("crown")
                .resizable()
                .scaledToFit()
                .frame(width: 100)
                .scaleEffect(1.3)
                .rotationEffect(.degrees(-12))
                .offset(x: -20,y: -22)
                .shadow(color: .black.opacity(0.1), radius: 6, x: 6, y: 10)
                .zIndex(99)
            
            , alignment: .trailing
        )
    }
}

#Preview {
    UpgradePremiumCard()
        .padding()
}
