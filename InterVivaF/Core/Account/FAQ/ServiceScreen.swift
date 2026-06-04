//
//  ServiceScreen.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 06/02/25.
//

import SwiftUICore
import SwiftUI

struct ServiceScreen: View {
    @State var arr: [FAQDataModel] = [
        FAQDataModel(title: "What services does Interviva offer?",
                     description: "Interviva provides mock interviews, contests, quizzes, and video call-based interview practice using a gamification model to enhance your preparation."),

        FAQDataModel(title: "How do mock interviews work on Interviva?",
                     description: "You can select a subject, get matched with another participant, and conduct a one-on-one mock interview through a video call using Stream integration."),

        FAQDataModel(title: "Does Interviva provide real interview questions?",
                     description: "Yes, we offer real interview questions sourced from industry professionals and previous candidates to help you practice effectively."),

        FAQDataModel(title: "Can I take quizzes on Interviva?",
                     description: "Yes, Interviva offers subject-specific quizzes to test your knowledge and track your progress."),

        FAQDataModel(title: "What are Interviva contests?",
                     description: "Interviva hosts interview-based contests where participants compete to answer questions, win rewards, and improve their ranking on leaderboards."),

        FAQDataModel(title: "How does the video calling feature work?",
                     description: "Interviva uses Stream integration for seamless one-on-one video calls. You’ll be connected with another participant based on the selected subject."),

        FAQDataModel(title: "Can I track my progress on Interviva?",
                     description: "Yes, Interviva provides progress tracking through leaderboards, badges, and performance analytics based on your mock interviews and quizzes."),

        FAQDataModel(title: "Are there any mentorship services available?",
                     description: "Currently, Interviva connects you with peer participants for practice. We are working on a mentorship feature to allow users to connect with experienced professionals."),

        FAQDataModel(title: "Does Interviva offer premium services?",
                     description: "Yes, Interviva offers premium plans with additional features such as exclusive interview questions, advanced analytics, and priority matchmaking for mock interviews."),

        FAQDataModel(title: "How do I report a technical issue with a service?",
                     description: "If you face any issues, go to the 'Help & Support' section in the app or email us at support@interviva.com.")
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
    ServiceScreen()
        .background(.gray.opacity(0.1))
}
