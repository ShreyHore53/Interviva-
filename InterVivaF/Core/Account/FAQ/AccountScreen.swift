//
//  AccountScreen.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 06/02/25.
//

import SwiftUICore
import SwiftUI

struct AccountScreen: View {
    @State var arr: [FAQDataModel] = [
        FAQDataModel(title: "How do I create an Interviva account?",
                     description: "You can create an account by signing up with your email and password or using third-party login options like Google or Apple."),

        FAQDataModel(title: "How do I log in to my Interviva account?",
                     description: "Open the app, enter your registered email and password, and tap 'Log In'. You can also log in using Google or Apple if you registered with those options."),

        FAQDataModel(title: "I forgot my password. How can I reset it?",
                     description: "Go to the login screen, tap 'Forgot Password,' and enter your registered email. You'll receive a link to reset your password."),

        FAQDataModel(title: "Can I change my registered email address?",
                     description: "Currently, changing the registered email is not supported. You may need to create a new account with your preferred email."),

        FAQDataModel(title: "How do I delete my Interviva account?",
                     description: "To delete your account, go to 'Settings' > 'Account' > 'Delete Account' and follow the instructions. This action is irreversible."),

        FAQDataModel(title: "How do I update my profile information?",
                     description: "Go to the 'Profile' section, tap 'Edit Profile,' and update your details such as name, profile picture, and other preferences."),

        FAQDataModel(title: "Can I use Interviva on multiple devices?",
                     description: "Yes, you can log in to your Interviva account on multiple devices using the same credentials. Your data is synced across devices."),

        FAQDataModel(title: "Why am I unable to log in to my account?",
                     description: "Ensure you're using the correct email and password. If the issue persists, try resetting your password or contact support at support@interviva.com."),

        FAQDataModel(title: "How do I link my Google or Apple account to Interviva?",
                     description: "You can link your Google or Apple account during sign-up or later in the 'Account Settings' section."),

        FAQDataModel(title: "Is my account data secure?",
                     description: "Yes, Interviva prioritizes security and uses encryption to protect your data. We do not share your personal information with third parties without consent.")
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
    AccountScreen()
        .background(.gray.opacity(0.1))
}
