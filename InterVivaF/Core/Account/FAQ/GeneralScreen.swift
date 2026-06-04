//
//  GeneralScreen.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 06/02/25.
//

import SwiftUICore
import SwiftUI



struct GeneralScreen: View {
    
    @State var arr: [FAQDataModel] = [
        FAQDataModel(title: "What is Interviva?",
                     description: "Interviva is an interview preparation app that helps users practice mock interviews, participate in contests, and improve their skills through gamification."),
        
        FAQDataModel(title: "How do I start a mock interview?",
                     description: "To start a mock interview, select a subject, find a matching participant, and join a one-on-one video call using Stream integration."),

        FAQDataModel(title: "Is Interviva free to use?",
                     description: "Interviva offers both free and premium features. You can access basic mock interviews and quizzes for free, while premium features provide advanced analytics and exclusive contests."),

        FAQDataModel(title: "How does the gamification model work?",
                     description: "Interviva rewards users with points and badges for completing mock interviews, quizzes, and contests. You can track your progress and compete with others on leaderboards."),

        FAQDataModel(title: "How can I reset my password?",
                     description: "You can reset your password by going to the login screen, clicking on 'Forgot Password,' and following the instructions sent to your registered email."),

        FAQDataModel(title: "What subjects are available for mock interviews?",
                     description: "Interviva supports various subjects, including Computer Science, Mathematics, History, and more. You can choose a subject and connect with participants preparing for the same topic."),

        FAQDataModel(title: "Can I schedule an interview with a specific user?",
                     description: "Currently, Interviva matches users randomly based on subject selection. However, we are working on a feature to allow scheduled interviews with friends or mentors."),

        FAQDataModel(title: "How do I participate in contests?",
                     description: "You can find active contests in the 'Contests' section. Register for an event, complete the required tasks, and compete with others to earn rewards."),

        FAQDataModel(title: "Does Interviva provide real interview questions?",
                     description: "Yes, Interviva includes real interview questions sourced from industry professionals and previous candidates to help you practice effectively."),

        FAQDataModel(title: "How do I contact support?",
                     description: "For any issues or queries, visit the 'Help & Support' section in the app or email us at support@interviva.com.")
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
    GeneralScreen()
        .background(.gray.opacity(0.1))
}
