//
//  SetupUser10.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/01/25.
//



import SwiftUI

struct SetupUser10: View {
    
    @Binding var showSignUpSignInView : Bool
    @State var selectedOptions : Set<String> = []
    @State var currentUser : AuthDataResultModel? = nil
    
    let options = [
        "Social Media",
        "Google Search",
        "YouTube",
        "App Store",
        "Friends / Family"
    ]
    
    var body: some View {
            VStack {
                
                Spacer()
                
                Group {
                    Text("Lastly, how did you hear about InterViva?")
                        .font(.title)
                        .fontWeight(.bold)
                        .padding(.bottom, 1)
                    
                    Text("This helps us understand where our users come from.")
                        .font(.callout)
                        .fontWeight(.light)
                        .foregroundStyle(.black.opacity(0.6))
                        .padding(.bottom, 20)
                        .padding(.horizontal, 5)
                }
                .multilineTextAlignment(.center)
                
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
                
                Spacer()
                
                    Button {
                        if let currentUser {
                            Task {
                                do {
                                    try await UserManager.shared.userDocument(userId: currentUser.uid).setData([
                                        "reference" : convertSetToArray()
                                    ], merge: true)
                                    showSignUpSignInView = false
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
    SetupUser10(showSignUpSignInView: .constant(false))
}
