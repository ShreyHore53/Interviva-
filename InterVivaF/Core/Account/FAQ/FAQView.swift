//
//  FAQView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 06/02/25.
//

import SwiftUI

struct FAQDataModel: Hashable {
    let title: String
    let description: String
}

struct FAQView: View {
    @State private var selectedIndex: Int = 0
    var body: some View {
        ZStack {
            Color.gray.opacity(0.1).ignoresSafeArea()
            VStack {
                
                Picker("Select the screen", selection: $selectedIndex) {
                    Text("General").tag(0)
                    Text("Account").tag(1)
                    Text("Services").tag(2)
                    Text("Study").tag(3)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                .padding(.top, 5)
                
                VStack {
                    if selectedIndex == 0 {
                        GeneralScreen()
                    } else if selectedIndex == 1 {
                        AccountScreen()
                    } else if selectedIndex == 2 {
                        ServiceScreen()
                    } else {
                        StudyScreen()
                    }
                }
                .padding(.top, 25)
                
            }
            
            .navigationTitle("FAQ")
        }
    }
}

#Preview {
    NavigationStack {
        FAQView()
    }
}

