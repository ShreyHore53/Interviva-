//
//  TermsOfService.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 06/02/25.
//

import SwiftUI

struct TOSModel: Hashable {
    let title: String
    let description: String
}

struct TermsOfService: View {

    @State var arr: [TOSModel] = [
        TOSModel(title: "Introduction", description: "Welcome to 'Interviva'! These Terms of Service (\"Terms\") govern your use of our application, website, and services.\nBy using Interviva, you agree to these Terms. If you do not agree, please do not use our services.\nInterviva is an interview preparation platform that offers:\n\t✅ Mock interviews\n\t✅ Quizzes\n\t✅ Contests\n\t✅ Video call-based interactions\n\tOur goal is to help users enhance their interview skills through practice and gamification."),
        
        TOSModel(title: "User Eligibility", description: "- You must be at least 13 years old to use Interviva.\n- If you are under 18, you must have parental or guardian consent.\n- You are responsible for providing accurate account information."),
        
        TOSModel(title: "Account Registration & Security", description: "- You must create an account to access certain features.\n- You are responsible for maintaining the confidentiality of your account credentials.\n- We are not liable for unauthorized access to your account."),
        
        TOSModel(title: "Use of Services", description: "You agree to use Interviva in accordance with the following:\n\t✅ You will use the platform for educational and interview preparation purposes.\n\t❌ You will not engage in harassment, hate speech, or offensive behavior.\n\t❌ You will not use bots, scripts, or automation to manipulate the system.\n\t❌ You will not share or distribute unauthorized content from Interviva."),
        
        TOSModel(title: "Video Calling & Communication", description: "- Interviva allows users to engage in video calls for mock interviews.\n- Users must respect one another and adhere to professional conduct.\n- Calls may not be recorded, shared, or misused in any way."),
        
        TOSModel(title: "Payments & Subscription (If Applicable)", description: "- Some features may require a subscription or one-time payment.\n- Payments are processed securely through third-party services.\n- Refund policies will be governed by our Refund Policy (if applicable)."),
        
        TOSModel(title: "Content Ownership & Licensing", description: "- Users may contribute content such as interview questions and responses.\n- By submitting content, you grant Interviva a non-exclusive license to use it for platform improvements."),
        
        TOSModel(title: "Privacy & Data Protection", description: "- Your data is handled as outlined in our 'Privacy Policy'.\n- We use encryption and secure methods to protect your personal information.\n- By using Interviva, you agree to our data collection practices."),
        
        TOSModel(title: "Termination of Service", description: "- We reserve the right to suspend or terminate accounts that violate our Terms.\n- Users can delete their accounts at any time through the settings."),
        
        TOSModel(title: "Limitation of Liability", description: "Interviva is provided \"as is.\" We do not guarantee:\n\t- Uninterrupted service or error-free functionality.\n\t- Success in job interviews or academic exams."),
        
        TOSModel(title: "Changes to These Terms", description: "- We may update these Terms from time to time.\n- Continued use of the service means you accept the new Terms."),
        
        TOSModel(title: "Contact Information", description: "For questions or concerns about these Terms, contact us at 'support@interviva.com'.")
    ]
    
    var body: some View {
        ZStack {
            Color.gray.opacity(0.1).ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                
                VStack(alignment: .leading) {
                    
                    VStack(alignment: .leading) {
                        Text("Effective Date: Jan 6, 2025")
                            .font(.title3)
                            .fontWeight(.semibold)
                        
                        Text("Welcome to Interviva! These Terms of Service (\"Terms\") govern your use of our application, website, and services. By using Interviva, you agree to these Terms. If you do not agree, please do not use our services.")
                            .foregroundStyle(.black.opacity(0.9))
                    }
                    .padding(.bottom, 20)
                    
                    ForEach(Array(arr.enumerated()) ,id: \.offset) { (idx,ele) in
                        Text("\(idx + 1). \(ele.title)")
                            .font(.title3)
                            .fontWeight(.semibold)
                        
                        Text(ele.description)
                            .foregroundStyle(.black.opacity(0.9))
                            .padding(.bottom, 10)
                    }
                    
                }
                .padding()
            }
            .navigationTitle("Terms of Service")
        }
    }
}

#Preview {
    NavigationStack {
        TermsOfService()
    }
}
