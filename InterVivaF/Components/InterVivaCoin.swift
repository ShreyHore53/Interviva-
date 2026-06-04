//
//  InterVivaCoin.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 16/01/25.
//

import SwiftUI

struct InterVivaCoin: View {
    var body: some View {
        ZStack {
            Circle()
                .fill(
                    LinearGradient(colors: [.orange, .yellow], startPoint: .bottom, endPoint: .top)
                )
            
            Image("Vector")
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .scaleEffect(0.6)
                .foregroundStyle(.white)
        }
    }
}

#Preview {
    InterVivaCoin()
        .padding()
}
