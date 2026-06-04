//
//  RootView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 08/01/25.
//

import SwiftUI

struct RootView: View {
    
    @State var showSignUpSignInView : Bool = true
    
    var body: some View {
        ZStack {
            if !showSignUpSignInView {
                HomeView(showSignUpSignInView: $showSignUpSignInView)
            }
        }
        .fullScreenCover(isPresented: $showSignUpSignInView) {
            SignUpSignInView(showSignUpSignInView: $showSignUpSignInView)
        }
    }
}

#Preview {
    RootView()
}
