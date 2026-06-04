
import Foundation
import Firebase
import FirebaseFirestore

@MainActor
class LibraryDetailViewModel: ObservableObject {
    @Published var userSpecificStudySetArr: [StudySetModel] = []
    @Published var currentUser: AuthDataResultModel? = nil
    
    let db = Firestore.firestore()
    
    func getCurrentUser() {
        do {
            currentUser = try AuthenticationManager.shared.getCurrentUser()
        } catch {
            print("Error while getting current user: \(error.localizedDescription)")
        }
    }
    
    func AddStudySetToUserSpecificStudySetArr(_ studySet: StudySetModel) async {
        
        guard let userId = currentUser?.uid else { return }
        
        let ref = db.collection("users").document(userId).collection("library")
        
        do {
            try await ref.document(studySet.id).setData(from: studySet, merge: true)
        } catch {
            print("Error while adding the study set to the user specific study set array: \(error.localizedDescription)")
        }
    }
    
    func fetchUserSpecificStudySetArr() async {
        guard let userId = currentUser?.uid else { return }
        
        let ref = db.collection("users").document(userId).collection("library")
        
        do {
            let snapshot = try await ref.getDocuments()
            var tempArr: [StudySetModel] = []
            
            for document in snapshot.documents {
                let data = document.data()
                
                if let id = data["id"] as? String,
                   let subjectTitle = data["subject_title"] as? String,
                   let flashcardCount = data["flashcard_count"] as? Int,
                   let exerciseCount = data["exercise_count"] as? Int,
                   let caseTypeString = data["case_type"] as? String,
                   let caseType = CaseType(rawValue: caseTypeString),
                   let visibilityString = data["visiblity"] as? String,
                   let visiblity = VisiblityType(rawValue: visibilityString),
                   let accentColorString = data["accent_color"] as? String,
                   let accentColor = CustomEnumForColor(rawValue: accentColorString),
                   let totalViewed = data["total_viewed"] as? Int,
                   let showProgress = data["show_progress"] as? Bool,
                   let progress = data["progress"] as? Double,
                   let subject = data["subject"] as? String,
                   let createdBy = data["created_by"] as? String{
                    
                    let flashcardSnapshot = try await db.collection("flashcards").whereField("study_set_id", isEqualTo: id).getDocuments()
                    
                    let exerciseSnapshot = try await db.collection("exercises").whereField("study_set_id", isEqualTo: id).getDocuments()
                    
                    let studySetModel = StudySetModel(
                        id: id,
                        subjectTitle: subjectTitle,
                        flashcardCount: flashcardSnapshot.count,
                        exerciseCount: exerciseSnapshot.count,
                        accentColor: accentColor,
                        caseType: caseType,
                        visiblity: visiblity,
                        totalViewed: totalViewed,
                        showProgress: showProgress,
                        progress: progress,
                        subject: subject,
                        createdBy: createdBy
                    )
                    
                    tempArr.append(studySetModel)
                    
                }
            }
            
            print("Fetched \(tempArr.count) study sets.")
            
            userSpecificStudySetArr = tempArr
        } catch {
            print("Error while fetching the user specific study set array: \(error.localizedDescription)")
        }
    }
  
    
    func checkIfUserAlreadyAddedStudySetToLibrary(_ id: String) async -> Bool {
        guard let userId = currentUser?.uid else { return false }
        
        do {
            let ref = db.collection("users").document(userId).collection("library")
            let snapshot = try await ref.getDocuments()
            for document in snapshot.documents {
                let data = document.data()
                
                if let fetchedId = data["id"] as? String {
                    if fetchedId == id {
                        return true
                    }
                }
            }
            
        } catch {
            print("Error while checking if user already added study set to library: \(error.localizedDescription)")
            return false
        }
        
        return false
    }
          
}
