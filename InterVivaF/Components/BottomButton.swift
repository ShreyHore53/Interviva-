//
//  BottomButton.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 07/01/25.
//

import SwiftUI

import SwiftUI

struct BottomButton<Destination : View>: View {
    var text : String = "Button"
    var width : CGFloat = 50
    var height : CGFloat = 20
    var textColor : Color = .white
    var backgroundColor : Color = .green
    var outlineColor : Color = .black
    var outlineWidth : CGFloat = 2
    var destination : Destination
    
    var body: some View {
        NavigationLink(destination: destination) {
            Text(text)
                .fontWeight(.semibold)
                .foregroundStyle(textColor)
                .padding(.vertical, height)
                .padding(.horizontal, width)
                .background(
                    Capsule()
                        .fill(backgroundColor)
                    
                )
                .overlay {
                    Capsule()
                        .stroke(lineWidth: outlineWidth)
                        .fill(outlineColor)
                }
        }
    }
}

#Preview {
    NavigationStack {
        BottomButton(destination: Text("this is the destination"))
    }
}

