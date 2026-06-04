//
//  TermsAndConditions.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 06/02/25.
//

import SwiftUI

struct TACModel: Hashable {
    let title: String
    let description: String
}

struct TermsAndConditions: View {
    
    @State var arr: [TOSModel] = [
        TOSModel(title: "Introduction", description: "Welcome to Interviva! These Terms & Conditions (\"Terms\") govern your use of our application, website, and services. By using Interviva, you agree to these Terms. If you do not agree, please do not use our services."),
        
        TOSModel(title: "Definitions", description: "- \"Interviva\" refers to the mobile application and all services provided within it.\n- \"User\" refers to any individual accessing or using the app.\n- \"Content\" refers to any text, images, videos, quizzes, or other materials within the app."),
        
        TOSModel(title: "User Eligibility", description: "- You must be at least 13 years old to use Interviva.\n- If you are under 18, you must have parental or guardian consent.\n- By using our services, you confirm that you have the legal right to enter into this agreement."),
        
        TOSModel(title: "Account Registration", description: "- Users must create an account to access full features such as mock interviews, quizzes, contests, and video calls.\n- You are responsible for keeping your login credentials secure.\n- We are not responsible for unauthorized access to your account due to negligence."),
        
        TOSModel(title: "Use of Services", description: "By using Interviva, you agree:\n✅ To use the app only for interview preparation and educational purposes.\n✅ To respect other users and communicate in a professional manner.\n❌ Not to harass, bully, or misuse the platform for unethical purposes.\n❌ Not to distribute or copy any content from Interviva without permission.\n❌ Not to use bots, scripts, or automation to manipulate the system.\n\nFailure to follow these rules may result in suspension or permanent account termination."),
        
        TOSModel(title: "Video Calling & Communication", description: "- Users can participate in mock interviews via video calls.\n- Calls must remain respectful and professional at all times.\n- Recording, sharing, or misusing video calls is strictly prohibited."),
        
        TOSModel(title: "Subscription & Payments", description: "- Some features may require paid subscriptions or one-time purchases.\n- Payments are securely processed through third-party payment providers.\n- Subscription cancellations and refunds will follow our Refund Policy."),
        
        TOSModel(title: "Content Ownership & Licensing", description: "- Users may contribute content (e.g., interview responses, questions, feedback).\n- By submitting content, you grant Interviva a non-exclusive license to use it for platform improvements.\n- Interviva holds full ownership over all app-generated content."),
        
        TOSModel(title: "Privacy & Data Protection", description: "- We respect user privacy and handle data according to our Privacy Policy.\n- We use encryption and security measures to protect personal information.\n- By using Interviva, you agree to our data collection practices."),
        
        TOSModel(title: "Termination of Services", description: "- We reserve the right to suspend or terminate accounts that violate these Terms.\n- Users can delete their accounts at any time from the settings.\n- Once an account is deleted, all data may be permanently removed."),
        
        TOSModel(title: "Limitation of Liability", description: "- Interviva is provided \"as is\" with no guarantees of uninterrupted service.\n- We do not guarantee interview success or job placement.\n- We are not liable for any damages or losses resulting from the use of our app."),
        
        TOSModel(title: "Changes to These Terms", description: "- We may update these Terms & Conditions from time to time.\n- If changes are made, users will be notified via the app or email.\n- Continued use of the app means you accept the new terms."),
        
        TOSModel(title: "Contact Information", description: "For any questions, concerns, or legal inquiries, contact us at:\n📧 support@interviva.com")
    ]
    
    var body: some View {
        ZStack {
            Color.gray.opacity(0.1).ignoresSafeArea()
            
            ScrollView {
                VStack {
                    ForEach(Array(arr.enumerated()), id: \.offset) { (idx, ele) in
                        Text(ele.title)
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        TermsAndConditions()
    }
}
