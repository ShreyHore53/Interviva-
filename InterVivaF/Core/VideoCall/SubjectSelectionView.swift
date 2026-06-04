import SwiftUI

struct SubjectSelectionView: View {

    @StateObject var vm = SubjectSelectionViewModel()
    @State private var isNavigating = false
    @State private var selectedSubject: SubjectModel?
    @State private var callId: String?
    @State private var currentUser: AuthDataResultModel?
    @State private var token: String?

    var body: some View {
        NavigationStack {
            ZStack {
                Color.gray.opacity(0.1).ignoresSafeArea()

                ScrollView {
                    VStack {
                        ForEach(vm.subjects) { subject in
                            NavigationLink {
                                TempView(subject: subject)
                            } label: {
                                VideoCallCard(
                                    title: subject.subjectName,
                                    topic: subject.subjectTopic,
                                    totalOnline: subject.onlineParticipants
                                )
                            }

                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Mock Interview")
            .onAppear {
                Task {
                    do {
                        print("loading subjects")
                        try await vm.loadSubjects()
                    } catch {
                        print(error.localizedDescription)
                    }
                }
            }
        }
    }

}

#Preview {
    NavigationStack {
        SubjectSelectionView()
    }
}
