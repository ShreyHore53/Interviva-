//
//  StudyScreen.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 06/02/25.
//

import SwiftUICore
import SwiftUI

struct StudyScreen: View {
    @State var arr: [FAQDataModel] = [
        FAQDataModel(title: "How can I use Interviva to improve my studies?",
                     description: "Interviva offers mock interviews, quizzes, and contests to help you practice and enhance your understanding of various subjects."),

        FAQDataModel(title: "What subjects are available for study on Interviva?",
                     description: "Interviva supports a variety of subjects, including Computer Science, Mathematics, History, Business, and more."),

        FAQDataModel(title: "Can I choose specific topics to study?",
                     description: "Yes, you can select specific topics within each subject to focus on mock interviews, quizzes, and study materials."),

        FAQDataModel(title: "How do quizzes help with learning?",
                     description: "Quizzes test your knowledge and help reinforce key concepts. You can track your progress and identify areas for improvement."),

        FAQDataModel(title: "Are the study materials based on real interviews?",
                     description: "Yes, Interviva provides real interview questions and study materials sourced from professionals and previous candidates."),

        FAQDataModel(title: "Can I study alone, or do I need a partner?",
                     description: "Interviva allows both solo study through quizzes and paired study through mock interviews with other users."),

        FAQDataModel(title: "How does Interviva track my study progress?",
                     description: "Interviva tracks your performance through quiz scores, mock interview feedback, and progress analytics."),

        FAQDataModel(title: "Is there a way to practice without a live interview?",
                     description: "Yes, you can take self-paced quizzes or review interview questions and sample answers in the study section."),

        FAQDataModel(title: "How often should I use Interviva for effective learning?",
                     description: "Consistent practice is key! We recommend taking at least one quiz or mock interview daily to improve your skills."),

        FAQDataModel(title: "Can I bookmark important study materials?",
                     description: "Yes, Interviva allows you to bookmark key questions and study materials for quick access later.")
    ]


    
    var body: some View {
        ZStack {
            
                ScrollView(showsIndicators: false) {
                    ForEach(arr, id: \.self) { idx in
                        FoldingCard(
                            fold: idx == arr.first ? true : false,
                            title: idx.title,
                            description: idx.description
                        )
                    }
                }
                .padding(.horizontal)
        }
    }
}

#Preview {
    StudyScreen()
        .background(.gray.opacity(0.1))
}
