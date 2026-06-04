//
//  FlashcardViewAllView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 18/04/25.
//

import SwiftUI

struct FlashcardViewAllView: View {

    @State var flashcardArr: [FlashcardModel]
    @State var studySetId: String?
    @State var isAlreadyAddedToLibrary: Bool?

    var body: some View {
        ZStack {
            Color.gray.opacity(0.2).ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading) {
                    
                    Text("\(flashcardArr.count) flashcards")
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    VStack {
                        ForEach(flashcardArr) { ele in
                            NavigationLink {
                                Flashcard(
                                    navigationTitle: ele.flashcardTitle,
                                    flashcardId: ele.id ?? "",
                                    studySetId: studySetId,
                                    isAlreadyAddedToLibrary: isAlreadyAddedToLibrary
                                )
                            } label: {
                                MiniSubjectCard(
                                    subjectTitle: ele.flashcardTitle,
                                    cardType: "flashcard",
                                    count: ele.flashcardCount,
                                    onEllipsisPressed: nil
                                )
                            }
                        }
                    }
                }
                .navigationTitle("Flashcards")
                .padding()
            }

        }
    }
}

#Preview {
    FlashcardViewAllView(flashcardArr: [])
}
