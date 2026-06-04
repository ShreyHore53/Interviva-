//
//  ContestQuestionViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 17/04/25.
//

import Foundation
import Firebase
import FirebaseFirestore

struct ContestQuestionAndSelectedOptionModel: Identifiable, Codable {
    var id: String
    var question: String = ""
    var options: [String] = ["", "", "", ""]
    var selectedOption: String = "NA"
    var correctAnswer: String = "NA"
    
    enum CodingKeys: String, CodingKey {
        case id
        case question
        case options
        case selectedOption = "selected_option"
        case correctAnswer = "correct_answer"
    }
}

@MainActor
class ContestQuestionViewModel: ObservableObject {
    @Published var questionArr: [ContestQuestionAndSelectedOptionModel] = []
    
    let db = Firestore.firestore()
    
    func fetchWeeklyContest() async  {
        
        var tempArr: [ContestQuestionAndSelectedOptionModel] = []
        
        do {
            let snapshot = try await db.collection("weekly_contest_questions").getDocuments()
            
            for document in snapshot.documents {
                let data = document.data()
                
                if let id = data["id"] as? String,
                   let question = data["question"] as? String,
                   let selectedOption = data["selected_option"] as? String,
                   let correctAnswer = data["correct_answer"] as? String,
                   let options = data["options"] as? [String] {
                    
                    tempArr.append(
                        ContestQuestionAndSelectedOptionModel(
                            id: id,
                            question: question,
                            options: options,
                            selectedOption: selectedOption,
                            correctAnswer: correctAnswer
                        )
                    )
                }
                
            }
            
            questionArr = tempArr
            
        } catch {
            print("Error while fetcing weekly contest: \(error.localizedDescription)")
        }
    }
    
    func submitWeeklyContest() async {
        let ref = db.collection("weekly_contest_submission")
        do {
            let userId = try AuthenticationManager.shared.getCurrentUser()
            let id = UUID().uuidString
            try await ref.document(id).setData([
                "id": id,
                "submitted_by": userId.uid
            ], merge: true)
            
            for ele in questionArr {
                let responseId = UUID().uuidString
                try await ref.document(id).collection("submitted_response").document(responseId).setData(from: ele, merge: true)
            }
        } catch {
            print("Error while submitting weekly contest: \(error.localizedDescription)")
        }
        
    }
    
    func fetchBiweeklyContest() async  {
        
        var tempArr: [ContestQuestionAndSelectedOptionModel] = []
        
        do {
            let snapshot = try await db.collection("biweekly_contest_questions").getDocuments()
            
            for document in snapshot.documents {
                let data = document.data()
                
                if let id = data["id"] as? String,
                   let question = data["question"] as? String,
                   let selectedOption = data["selected_option"] as? String,
                   let correctAnswer = data["correct_answer"] as? String,
                   let options = data["options"] as? [String] {
                    
                    tempArr.append(
                        ContestQuestionAndSelectedOptionModel(
                            id: id,
                            question: question,
                            options: options,
                            selectedOption: selectedOption,
                            correctAnswer: correctAnswer
                        )
                    )
                }
                
            }
            
            questionArr = tempArr
            
        } catch {
            print("Error while fetcing biweekly contest: \(error.localizedDescription)")
        }
    }
    
    func submitBiweeklyContest() async {
        let ref = db.collection("biweekly_contest_submission")
        do {
            let userId = try AuthenticationManager.shared.getCurrentUser()
            let id = UUID().uuidString
            try await ref.document(id).setData([
                "id": id,
                "submitted_by": userId.uid
            ], merge: true)
            
            for ele in questionArr {
                let responseId = UUID().uuidString
                try await ref.document(id).collection("submitted_response").document(responseId).setData(from: ele, merge: true)
            }
        } catch {
            print("Error while submitting weekly contest: \(error.localizedDescription)")
        }
        
    }
}
