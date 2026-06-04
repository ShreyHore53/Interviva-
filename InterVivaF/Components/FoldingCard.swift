//
//  FoldingCard.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 06/02/25.
//

import SwiftUI

struct FoldingCard: View {
    
    @State var fold: Bool = false
    @State var title : String = "What is InterViva?"
    @State var description: String = "AI (Artificial Intelligence) refers to the simulation of human intelligence in machines, enabling them to perform tasks that typically require human cognitive abilities, such as learning, problem-solving, decision-making, and language understanding."
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(title)
                    .font(.headline)
                    .fontWeight(.semibold)
                
                Spacer()
                
                Image(systemName: fold ? "chevron.up" : "chevron.down")

            }
            
            if fold {
                Divider()
                
                Text(description)
            }
            
        }
        .padding()
        .background(.white)
        .onTapGesture {
            withAnimation(.easeInOut) {
                fold.toggle()
            }
        }
        .cornerRadius(10)
        .shadow(color: .gray.opacity(0.1), radius: 3, x: 0, y: 0)
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.1).ignoresSafeArea()
        FoldingCard()
            .padding()
    }
}
