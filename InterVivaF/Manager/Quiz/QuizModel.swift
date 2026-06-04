//
//  TempQuizModel.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 07/02/25.
//

import Foundation
import FirebaseFirestore

struct QuizCategory: Identifiable, Codable {
    var id: String?
    var title: String
}

struct SubTopic: Identifiable, Codable {
    var id: String?
    var title: String
}

struct Quiz: Identifiable, Codable {
    var id: String?
    var title: String
}

struct Question: Identifiable, Codable {
    var id: String?
    var question: String
    var options: [String]
    var correctOption: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case question
        case options
        case correctOption = "correct_option"
    }
}


