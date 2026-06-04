//
//  BiweeklyContestViewModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 16/04/25.
//

import Foundation
import Firebase
import FirebaseFirestore

struct ContestUser: Identifiable, Codable {
    var id: String?
    var userId: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case userId = "user_id"
    }
}

@MainActor
class BiweeklyContestViewModel: ObservableObject {
    @Published var contestNumber : Int = 168
    
    @Published var isRegistered : Bool = false
    
    @Published var bonusPrizes : [String] = [
        "- Contestants ranked 1st ~ 3rd will win a LeetCode Water Bottle",
        "- Contestants ranked 4th ~ 10th will win a LeetCode Big O Notebook"
    ]
    
    @Published var importantNotes : [String] = [
            "- To provide a better contest and ensure fairness, we listened to LeetCoders' feedback and put in lots of thoughts behind the updated contest rule. Please check out our new contest rule which covers more scenarios with details explained.",
            "- The penalty time of 5 minutes will be applied for each wrong submission.",
            "- To ensure the fairness of the contest, LeetCode will hide some test cases during the contest. When users submit incorrect submissions, LeetCode will not show the hidden test cases to the users.",
            "- The final rating of this contest will be updated within 5 working days after the contest."
        ]
    
    @Published var contestViolationRules: [String] = [
        "- One user submitting with multiple accounts during a contest.LCUS (leetcode.com) account and LCCN (leetcode-cn.com) account are considered to be separate accounts, even if both accounts belong to the same user.",
        "- Multiple accounts submitting similar code for the same problem.",
        "- Creating unwanted disturbances which interrupt other users' participation in a contest.",
        "- Disclosing contest solutions in public discuss posts before the end of a contest.",
        "- The use of code generation tools or any external assistance for solving problems is strictly prohibited.This includes, but is not limited to, actions such as inputting problem statements, test cases, or solution code into external assistance tools."
    ]
    
    @Published var prizeArr : [PrizeModel] = [
        PrizeModel(position: "1st", prize: 7000),
        PrizeModel(position: "2nd", prize: 4000),
        PrizeModel(position: "3rd", prize: 1500),
        PrizeModel(position: "4 - 50th", prize: 800),
        PrizeModel(position: "51 -  100th", prize: 400),
        PrizeModel(position: "101 - 200th", prize: 80),
        PrizeModel(position: "Participate", prize: 10)
    ]
    
    @Published var contestDeadline: String = ""
    @Published var showPopup: Bool = false
    @Published var popupMessage: String = ""
    
    let currentDate: Date = Date()
    
    let db = Firestore.firestore()
    
    func registerForContest() async {
        
        do {
            let currentUser = try AuthenticationManager.shared.getCurrentUser()
            
            let id = UUID().uuidString
            
            let contestUser = ContestUser(id: id, userId: currentUser.uid)
            
            try await db.collection("biweekly_contest_registration").document(id).setData(from: contestUser)
            
            print("Regiestered for biweekly contest")
        } catch {
            print("Error while registering for biweekly contest: \(error.localizedDescription)")
        }
        
    }
    
    func checkUserIsRegistered() async -> Bool {
        do {
            
            let currentUser = try AuthenticationManager.shared.getCurrentUser()
            
            let querySnapshot = try await db.collection("biweekly_contest_registration").whereField("user_id", isEqualTo: currentUser.uid).getDocuments()
            
            return !querySnapshot.documents.isEmpty
            
            print("User is already registered for biweekly contest")
            
        }  catch {
            print("Error checking user registration: \(error.localizedDescription)")
            return false
        }
    }
    
    func getContestDeadline() async {
        let ref = db.collection("biweekly_contest_deadline")
        do {
            let snapshot = try await ref.getDocuments()
            
            for document in snapshot.documents {
                let data = document.data()
                
                contestDeadline = data["deadline"] as? String ?? "No deadline found"
            }
            
        } catch {
            print("Error while getting contest deadline: \(error.localizedDescription)")
        }
        
    }
    
    func convertStringToDate(_ dateString: String) -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yy, hh:mm a" // or whatever your format is
        return formatter.date(from: dateString)
    }

}

