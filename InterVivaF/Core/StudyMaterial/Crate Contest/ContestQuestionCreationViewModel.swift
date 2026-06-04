//
//  ContestQuestionCreationViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 26/04/25.
//

import Firebase
import FirebaseFirestore
import Foundation

struct DeadlineModel: Codable, Identifiable {
    let id: String
    let deadline: String
}

@MainActor
class ContestQuestionCreationViewModel: ObservableObject {
    let db = Firestore.firestore()
    @Published var questionArr: [ContestQuestionAndSelectedOptionModel] = [
        ContestQuestionAndSelectedOptionModel(id: UUID().uuidString)
    ]

    func setDeadlineForWeeklyContest(deadline: String) async {
        let ref = db.collection("weekly_contest_deadline")
        let id = UUID().uuidString
        let deadlineModel = DeadlineModel(id: id, deadline: deadline)

        do {
            try await ref.document(id).setData(from: deadlineModel, merge: true)
        } catch {
            print(
                "Error while uploading deadline: \(error.localizedDescription)")
        }
    }

    func uploadQuestionsForWeeklyContest(questionModel: ContestQuestionAndSelectedOptionModel) async {
        let ref = db.collection("weekly_contest_questions")
        let id = questionModel.id

        do {
            try await ref.document(id).setData(from: questionModel, merge: true)
        } catch {
            print(
                "Error while uploading questions: \(error.localizedDescription)"
            )
        }
    }

    func deleteDeadlineForWeeklyContest() async {
        let ref = db.collection("weekly_contest_deadline")

        do {
            let snapshot = try await ref.getDocuments()
            for document in snapshot.documents {
                try await ref.document(document.documentID).delete()
            }

            print("Successfully deleted document")
        } catch {
            print("Error deleting document: \(error.localizedDescription)")
        }
    }

    func deleteQuestionsForWeeklyContest() async {
        let ref = db.collection("weekly_contest_questions")

        do {
            let snapshot = try await ref.getDocuments()
            for document in snapshot.documents {
                try await ref.document(document.documentID).delete()
            }
        } catch {
            print("Error deleting questions: \(error.localizedDescription)")
        }
    }

    func deleteAllPreviousRegisteredUsersForWeeklyContest() async {
        let ref = db.collection("weekly_contest_registration")

        do {
            let snapshot = try await ref.getDocuments()
            for document in snapshot.documents {
                try await ref.document(document.documentID).delete()
            }
        } catch {
            print("Error deleting weekly users: \(error.localizedDescription)")
        }
    }

    func deleteAllPreviousResponsesOfUsersForWeeklyContest() async {
        let collectionRef = db.collection("weekly_contest_submission")

        do {
            let snapshot = try await collectionRef.getDocuments()

            for doc in snapshot.documents {
                let docID = doc.documentID
                let subcollectionRef = collectionRef.document(docID).collection(
                    "submitted_response")

                // Delete all documents in 'submitted_response' subcollection
                let subSnapshot = try await subcollectionRef.getDocuments()
                for subDoc in subSnapshot.documents {
                    try await subcollectionRef.document(subDoc.documentID)
                        .delete()
                }

                // Delete the parent document after subcollection is cleared
                try await collectionRef.document(docID).delete()
            }

            print(
                "All biweekly contest submissions and their responses deleted.")
        } catch {
            print(
                "Error while deleting user responses for weekly contest: \(error.localizedDescription)"
            )
        }
    }

    func setDeadlineForBiWeeklyContest(deadline: String) async {
        let ref = db.collection("biweekly_contest_deadline")
        let id = UUID().uuidString
        let deadlineModel = DeadlineModel(id: id, deadline: deadline)

        do {
            try await ref.document(id).setData(from: deadlineModel, merge: true)
        } catch {
            print(
                "Error while uploading deadline: \(error.localizedDescription)")
        }
    }

    func uploadQuestionsForBiWeeklyContest(questionModel: ContestQuestionAndSelectedOptionModel) async {
        let ref = db.collection("biweekly_contest_questions")
        let id = questionModel.id

        do {
            try await ref.document(id).setData(from: questionModel, merge: true)
        } catch {
            print(
                "Error while uploading questions: \(error.localizedDescription)"
            )
        }
    }

    func deleteDeadlineForBiWeeklyContest() async {
        let ref = db.collection("biweekly_contest_deadline")

        do {
            let snapshot = try await ref.getDocuments()
            for document in snapshot.documents {
                try await ref.document(document.documentID).delete()
            }

            print("Successfully deleted document")
        } catch {
            print("Error deleting document: \(error.localizedDescription)")
        }
    }

    func deleteQuestionsForBiWeeklyContest() async {
        let ref = db.collection("biweekly_contest_questions")

        do {
            let snapshot = try await ref.getDocuments()
            for document in snapshot.documents {
                try await ref.document(document.documentID).delete()
            }
        } catch {
            print("Error deleting questions: \(error.localizedDescription)")
        }
    }

    func deleteAllPreviousRegisteredUsersForBiweeklyContest() async {
        let ref = db.collection("biweekly_contest_registration")

        do {
            let snapshot = try await ref.getDocuments()
            for document in snapshot.documents {
                try await ref.document(document.documentID).delete()
            }
        } catch {
            print(
                "Error deleting biweekly users: \(error.localizedDescription)")
        }
    }

    func deleteAllPreviousResponsesOfUsersForBiweeklyContest() async {
        let collectionRef = db.collection("biweekly_contest_submission")

        do {
            let snapshot = try await collectionRef.getDocuments()

            for doc in snapshot.documents {
                let docID = doc.documentID
                let subcollectionRef = collectionRef.document(docID).collection(
                    "submitted_response")

                // Delete all documents in 'submitted_response' subcollection
                let subSnapshot = try await subcollectionRef.getDocuments()
                for subDoc in subSnapshot.documents {
                    try await subcollectionRef.document(subDoc.documentID)
                        .delete()
                }

                // Delete the parent document after subcollection is cleared
                try await collectionRef.document(docID).delete()
            }

            print(
                "All biweekly contest submissions and their responses deleted.")
        } catch {
            print(
                "Error while deleting user responses for biweekly contest: \(error.localizedDescription)"
            )
        }
    }
    
}
