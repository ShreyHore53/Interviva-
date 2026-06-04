//
//  FlashScreen.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 05/04/25.
//

import SwiftUI

struct FlashScreen: View {
    var body: some View {
        ZStack {
            VStack {
                Image("Vector")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 150, height: 150)
                
                Text("InterViva")
                    .font(.title)
                    .fontWeight(.semibold)
//               
//                Circle()
//                    .frame(width: 80, height: 80)
//                    .padding(.top, 60)
//                    .stroke(style: strokestyle)
            }
            
            
        }
    }
}

#Preview {
    FlashScreen()
}
