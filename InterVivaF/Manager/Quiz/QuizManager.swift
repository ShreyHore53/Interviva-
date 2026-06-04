//
//  TempQuizManager.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 07/02/25.
//

import Foundation
import FirebaseFirestore

class QuizManager {
    static let shared = QuizManager()
    private init() {}
    
    let db = Firestore.firestore()
    
    func fetchCategories() async throws -> [(QuizCategory, Int)] {
        let categorySnapshot = try await db.collection("temp_quiz_category").getDocuments()
        
        var results: [(QuizCategory, Int)] = []
        
        for document in categorySnapshot.documents {
            if let category = try? document.data(as: QuizCategory.self) {
                let subTopicCollection = db.collection("temp_quiz_category").document(document.documentID).collection("sub_topics")
                
                let countQuery = subTopicCollection.count
                let countSnapshot = try await countQuery.getAggregation(source: .server)
                let subTopicsCount = (countSnapshot.count as NSNumber).intValue
                
                results.append((category, subTopicsCount))
            }
        }
        
        return results
    }
    
    func fetchSubTopics(categoryId: String) async throws -> [(SubTopic, Int)] {
        let subTopicSnapshot = try await db.collection("temp_quiz_category").document(categoryId).collection("sub_topics").getDocuments()
        
        var results: [(SubTopic, Int)] = []
        
        for document in subTopicSnapshot.documents {
            if let subTopic = try? document.data(as: SubTopic.self) {
                let quizzesCollection = db.collection("temp_quiz_category").document(categoryId)
                                        .collection("sub_topics").document(document.documentID)
                                        .collection("quizzes")
                
                let countQuery = quizzesCollection.count
                let countSnapshot = try await countQuery.getAggregation(source: .server)
                let quizzesCount = (countSnapshot.count as NSNumber).intValue
                
                results.append((subTopic, quizzesCount))
            }
        }
        
        return results
    }
    
    func fetchQuizzes(categoryId: String, subTopicId: String) async throws -> [(Quiz, Int)] {
        let quizSnapshot = try await db.collection("temp_quiz_category").document(categoryId)
                                        .collection("sub_topics").document(subTopicId)
                                        .collection("quizzes").getDocuments()
        
        var results: [(Quiz, Int)] = []
        
        for document in quizSnapshot.documents {
            if let quiz = try? document.data(as: Quiz.self) {
                let questionCollection = db.collection("temp_quiz_category").document(categoryId)
                    .collection("sub_topics").document(subTopicId)
                    .collection("quizzes").document(document.documentID)
                    .collection("questions")
                
                let countQuery = questionCollection.count
                let countSnapshot = try await countQuery.getAggregation(source: .server)
                let questionCount = (countSnapshot.count as NSNumber).intValue
                
                results.append((quiz, questionCount))
            }
        }
        
        return results
    }
    
    func fetchQuestions(categoryId: String, subTopicId: String, quizzesId: String) async throws -> [Question] {
        let snapshot =
        try await db.collection("temp_quiz_category").document(categoryId)
                    .collection("sub_topics").document(subTopicId)
                    .collection("quizzes").document(quizzesId)
                    .collection("questions").getDocuments()
        
        return snapshot.documents.map { doc in
            Question(
                id: doc.documentID,
                question: doc["question"] as? String ?? "",
                options: doc["options"] as? [String] ?? [],
                correctOption: doc["correct_option"] as? String ?? ""
            )
        }
    }
    
    
    func uploadCategories(title: String) async throws {
        let ref = db.collection("temp_quiz_category")
        
        let id = UUID().uuidString
        
        try await ref.document(id).setData([
            "id": id,
            "title": title
        ], merge: true)
    }
    
    func uploadSubTopic(title: String, categoryId: String) async throws {
        let ref = db.collection("temp_quiz_category").document(categoryId).collection("sub_topics")
        
        let id = UUID().uuidString
        
        try await ref.document(id).setData([
            "id": id,
            "title": title
        ], merge: true)
    }
    
    func uploadQuizzes(title: String, categoryId: String, subTopicId: String) async throws {
        let ref = db.collection("temp_quiz_category").document(categoryId).collection("sub_topics").document(subTopicId).collection("quizzes")
        
        let id = UUID().uuidString
        
        try await ref.document(id).setData([
            "id": id,
            "title": title
        ], merge: true)
    }
    
    
    func uploadQuestions(question: String, options: [String], correctOption: String, categoryId: String, subTopicId: String, quizzesId: String) async throws {
        let ref = db.collection("temp_quiz_category").document(categoryId)
                    .collection("sub_topics").document(subTopicId)
                    .collection("quizzes").document(quizzesId)
                    .collection("questions")
        
        let id = UUID().uuidString
        
        try await ref.document(id).setData([
            "id": id,
            "question": question,
            "options": options,
            "correct_option": correctOption
        ], merge: true)
    }
}
