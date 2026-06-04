//
//  prac.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 16/04/25.
//

import SwiftUI

struct prac: View {
    
    var body: some View {
                    HStack {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Quiz Time!")
                                .font(.title3)
                                .fontWeight(.semibold)
                                .foregroundColor(.primary)
                            
                            Text("Test your knowledge with fun questions.")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        
                        Spacer()
                        
                        Image(systemName: "play.circle.fill")
                            .font(.system(size: 30))
                            .foregroundColor(.green)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(16)
                    .shadow(color: .gray.opacity(0.2), radius: 5, x: 0, y: 3)
                    .padding(.horizontal)
    }

}

#Preview {
    ZStack {
        Color.gray.opacity(0.2).ignoresSafeArea()
        prac()
    }
}
