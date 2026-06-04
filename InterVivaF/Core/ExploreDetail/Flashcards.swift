//
//  Flashcards.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 04/04/25.
//

import SwiftUI

struct Flashcards: View {
    @StateObject var vm = FlashcardsViewModel()
    var body: some View {
        ZStack {
            VStack {
                ScrollView(showsIndicators: false) {
                    VStack {
                        ForEach(vm.flashcardArr) { ele in
                            NavigationLink {
                                Flashcard(navigationTitle: ele.flashcardTitle, flashcardId: ele.id ?? "")
                            } label: {
                                SmallSubjectCard(
                                    subjectTitle: ele.flashcardTitle,
                                    count: ele.flashcardCount,
                                    cardType: "flashcards",
                                    internalTopic: ele.flashcardTopic,
                                    topic: ele.subject,
                                    totalViewed: ele.totalViewed,
                                    onEllipsisPressed: nil
                                )
                                .padding(.horizontal)
                            }
                        }
                    }
                    .padding(.bottom, 100)
                }
            }
            
            if vm.flashcardArr.count == 0 {
                ProgressView()
            }
        }
        .onAppear() {
            Task {
                await vm.fetchFlashcards()
            }
        }
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.2).ignoresSafeArea()
        Flashcards()
    }
}
