
import SwiftUI

struct SetupUser5: View {
    
    @Binding var showSignUpSignInView : Bool
    @State var selectedOption : String? = nil
    @State var currentUser : AuthDataResultModel? = nil
    @State var navigateToNextPage : Bool = false
    
    let options = [
        "Vellore Institute of Technology (VIT)",
          "Birla Institute of Technology and Science (BITS) Pilani",
          "Amity University",
          "Manipal Institute of Technology (MIT)",
          "SRM Institute of Science and Technology",
          "Lovely Professional University (LPU)",
          "Delhi Technological University (DTU)",
          "Jadavpur University",
          "Anna University",
          "Shiv Nadar University",
          "Chandigarh University",
          "Christ University",
          "Sathyabama Institute of Science and Technology",
          "PSG College of Technology",
          "Ramaiah Institute of Technology",
          "BMS College of Engineering",
          "Kalinga Institute of Industrial Technology (KIIT)",
          "PES University",
          "Jaypee Institute of Information Technology",
          "Vishwakarma Institute of Technology",
          "ICFAI University",
          "Symbiosis Institute of Technology",
          "University of Petroleum and Energy Studies (UPES)",
          "Galgotias University",
          "Sharda University",
          "Hindustan Institute of Technology and Science",
          "Bharath Institute of Higher Education and Research",
          "Dayananda Sagar College of Engineering",
          "Vel Tech Rangarajan Dr. Sagunthala R&D Institute of Science and Technology",
          "Acharya Institute of Technology",
          "Dr. M.G.R. Educational and Research Institute",
          "Graphic Era University",
          "Guru Gobind Singh Indraprastha University",
          "Siksha 'O' Anusandhan (SOA)",
          "Uttaranchal University",
          "Maharishi Markandeshwar (Deemed to be University)",
          "Lovely Professional University (LPU)",
        "Dr. Babasaheb Ambedkar Technological University (DBATU)",
        "Rashtrasant Tukoji Maharaj Nagpur University (RTMNU)"
    ]
    
    var body: some View {
        VStack {
            
            Spacer()
            
            Group {
                Text("Select your university")
                    .font(.title)
                    .fontWeight(.bold)
                    .padding(.bottom, 1)

                Text("Choose the college/university you are in now.")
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
                            
                            if selectedOption == options[i] {
                                Image(systemName: "checkmark")
                                    .font(.headline)
                                    .foregroundStyle(.green)
                            }
                        }
                        .padding(.horizontal)
                        .background(
                            RoundedRectangle(cornerRadius: 7)
                                .stroke(lineWidth: 2.5)
                                .foregroundStyle(selectedOption == options[i] ? .green : .gray.opacity(0.07))
                        )
                        .background(.black.opacity(0.001))
                        .onTapGesture {
                            selectedOption = options[i]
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
                                    "university" : selectedOption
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
                        .background(selectedOption == nil ? .green.opacity(0.4) : .green)
                        .foregroundStyle(.white)
                        .font(.headline)
                        .cornerRadius(40)
                }
                .disabled(selectedOption == nil)
                
                NavigationLink(destination: SetupUser6(showSignUpSignInView: $showSignUpSignInView), isActive: $navigateToNextPage) {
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
}

#Preview {
    SetupUser5(showSignUpSignInView: .constant(false))
}
