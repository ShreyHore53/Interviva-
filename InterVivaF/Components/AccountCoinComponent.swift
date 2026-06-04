//
//  AccountCoinComponent.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/05/25.
//

import SwiftUI

struct AccountCoinComponent: View {
    @State var coins: Int = 75000
    var body: some View {
        HStack(alignment: .center) {
            InterVivaCoin()
                .frame(width: ScreenSize.width / 15, height: ScreenSize.width / 15)
            
            Text("\(coins)")
                .fontWeight(.semibold)
        }
        .padding(.vertical, 6)
        .padding(.horizontal, 8)
        .background(
            Capsule()
                .stroke(style: StrokeStyle(lineWidth: 2))
                .foregroundStyle(
                    LinearGradient(colors: [.yellow, .orange], startPoint: .topLeading, endPoint: .bottomTrailing)
                )
        )
    }
}

#Preview {
    AccountCoinComponent()
}
