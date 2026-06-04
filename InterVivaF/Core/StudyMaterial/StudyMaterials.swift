//
//  StudyMaterials.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 23/04/25.
//

import SwiftUI

struct StudyMaterials: View {
    var body: some View {
        VStack {
            List {
                NavigationLink {
                    StudyMaterialsQuizCategoryView()
                } label: {
                    Text("Create Quiz")
                }

                NavigationLink {
                    ContestCreationView()
                } label: {
                    Text("Create Contest")
                }
                
                NavigationLink {
                    MockInterviewSubjectCreation()
                } label: {
                    Text("Create Mock Interview")
                }
                
            }
        }
        .navigationTitle("Study Materials")
        .navigationBarTitleDisplayMode(.large)
    }
}

#Preview {
    StudyMaterials()
}
