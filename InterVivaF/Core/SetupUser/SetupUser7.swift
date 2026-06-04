//
//  SetupUser7.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/01/25.
//

import SwiftUI

struct SetupUser7: View {
    
    @Binding var showSignUpSignInView : Bool
    @State var selectedOptions : Set<String> = []
    @State var currentUser : AuthDataResultModel? = nil
    @State var navigateToNextPage : Bool = false
    
    let options = [
        "Mathematics",
          "Physics",
          "Chemistry",
          "Economics",
          "Management Studies",
          "Business Administration",
          "Artificial Intelligence",
          "Data Science",
          "Cybersecurity",
          "Robotics",
          "Cloud Computing",
          "Machine Learning",
          "Blockchain Technology",
          "Nanotechnology",
          "Environmental Science",
          "Psychology",
          "Sociology",
          "Philosophy",
          "Political Science",
          "History",
          "Literature",
          "Linguistics",
          "Law",
          "Journalism and Mass Communication",
          "Public Administration",
          "Fine Arts",
          "Design",
          "Animation",
          "Photography",
          "Music",
          "Performing Arts",
          "Education",
          "Hotel Management",
          "Tourism Management",
          "Fashion Designing",
          "Interior Designing",
          "Culinary Arts",
          "Film Studies",
          "Social Work",
          "International Relations",
          "Human Resource Management",
          "Finance",
          "Marketing",
          "Hospitality Management",
          "Sports Management",
          "Agricultural Science",
          "Public Health"
    ]
    
    var body: some View {
        VStack {
            
            Spacer()
            
            Group {
                Text("Select your subjects")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.bottom, 1)

                Text("Choose your subject of study from the list.")
                    .font(.callout)
                    .fontWeight(.light)
                    .foregroundStyle(.black.opacity(0.6))
                    .padding(.bottom, 20)
                    .padding(.horizontal, 5)
            }
            .multilineTextAlignment(.center)
            
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(0..<options.count) { i in
                        HStack {
                            Text(options[i])
                                .font(.headline)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .frame(height: 55)
                            
                            if selectedOptions.contains(options[i]) {
                                Image(systemName: "checkmark")
                                    .font(.headline)
                                    .foregroundStyle(.green)
                            }
                        }
                        .padding(.horizontal)
                        .background(
                            RoundedRectangle(cornerRadius: 7)
                                .stroke(lineWidth: 2.5)
                                .foregroundStyle(selectedOptions.contains(options[i]) ? .green : .gray.opacity(0.07))
                        )
                        .background(.black.opacity(0.001))
                        .onTapGesture {
                            toggleOption(for: options[i])
                        }
                    }
                }
                .padding()
            }
            
            Spacer()
            
            VStack {
                Button {
                    if let currentUser {
                        Task {
                            do {
                                try await UserManager.shared.userDocument(userId: currentUser.uid).setData([
                                    "subjects" : convertSetToArray()
                                ], merge: true)
                                navigateToNextPage = true
                            } catch {
                                print(error.localizedDescription)
                            }
                        }
                    }
                } label: {
                    Text("Continue")
                        .padding(.horizontal, 140)
                        .padding(.vertical)
                        .background(selectedOptions.isEmpty ? .green.opacity(0.4) : .green)
                        .foregroundStyle(.white)
                        .font(.headline)
                        .cornerRadius(40)
                }
                .disabled(selectedOptions.isEmpty)
                
                NavigationLink(destination: SetupUser8(showSignUpSignInView: $showSignUpSignInView), isActive: $navigateToNextPage) {
                    EmptyView()
                }
            }
        }
        .onAppear() {
            Task {
                let getCurrentUser = try AuthenticationManager.shared.getCurrentUser()
                currentUser = getCurrentUser
            }
        }
    }
    
    private func toggleOption(for option: String) {
        if selectedOptions.contains(option) {
            selectedOptions.remove(option)
        } else {
            selectedOptions.insert(option)
        }
    }
    
    func convertSetToArray() -> [String] {
        return Array(selectedOptions)
    }
}

#Preview {
    SetupUser7(showSignUpSignInView: .constant(false))
}
