//
//  Explore.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 24/03/25.
//

import SwiftUI

struct Explore: View {

    @State var selectedIndex: Int = 0

    var body: some View {
        ZStack {

            Color.gray.opacity(0.2).ignoresSafeArea()

            VStack {

                logoAndExplore
                    .padding(.bottom)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        smallTopButtons("Study Sets", 0)
                        smallTopButtons("Flashcards", 1)
                        smallTopButtons("Exercise", 2)
                    }
                    .padding(.leading)
                    .padding(.vertical, 2)
                }
                
                ScrollView(showsIndicators: false) {
                    if selectedIndex == 0 {
                        StudySet()
                    } else if selectedIndex == 1 {
                        Flashcards()
                    } else {
                        Exercises()
                    }
                }
            }
        }
    }

    func smallTopButtons(_ title: String, _ idx: Int) -> some View {
        Text(title)
            .foregroundStyle(selectedIndex == idx ? .white : .black)
            .fontWeight(.medium)
            .padding(.vertical, 10)
            .padding(.horizontal)
            .background(
                selectedIndex == idx ? .green : .clear, in: Capsule()
            )
            .background(
                Capsule()
                    .stroke(lineWidth: 2)
                    .fill(
                        selectedIndex == idx
                            ? Color.green : Color.gray.opacity(0.2))
            )
            .onTapGesture {
                selectedIndex = idx
            }
    }

    var logoAndExplore: some View {
        HStack {
            Image("Vector")
                .resizable()
                .scaledToFit()
                .frame(width: 20)

            Spacer()
        }
        .padding(.horizontal)
        .overlay(
            Text("Explore")
                .font(.title2)
                .fontWeight(.bold)
        )
    }
}

#Preview {
    Explore()
}
