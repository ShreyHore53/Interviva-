//
//  Flashcard.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 06/04/25.
//

import SwiftUI

struct Flashcard: View {
    @State var navigationTitle: String
    @State private var isFlipped: Bool = false
    @StateObject var vm = FlashcardViewModel()
    @State var flashcardId: String
    @State var studySetId: String?
    @State var isAlreadyAddedToLibrary: Bool?
    @State var studySet: StudySetModel?

    var body: some View {
        ZStack {
            Color.gray.opacity(0.2).ignoresSafeArea()
            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading) {
                        HStack {
                            Text("\(vm.tempData.count) flashcards")
                                .font(.subheadline)
                            Spacer()
                        }
                        
                        ForEach(vm.tempData) { ele in
                            CardView(tempData: ele)
                                .padding(.bottom)
                        }
                        
                    }
                    .padding()
                }
                
                
                NavigationLink {
                    FlashcardPlay(tempData: vm.tempData, studySet: studySet)
                } label: {
                    Text("Play")
                        .foregroundStyle(.white)
                        .fontWeight(.semibold)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.green, in: Capsule())
                        .padding(.horizontal)
                        .offset(y: 10)
                        .background(.white)
                }

            }
        }
        .onAppear() {
            Task {
                await vm.fetchFlashcards(flashcardId: flashcardId)
                
                if isAlreadyAddedToLibrary ?? false {
                    guard let studySetId = studySetId else { return }
                    await RecentItemService.shared.addRecentFlashcardToRecentArr(studySetId: studySetId, flashcardId: flashcardId)
                }
            }
        }
        .navigationTitle(navigationTitle)
        .navigationBarTitleDisplayMode(.large)
    }
    
}

struct CardView: View {
    @State var tempData: FlashcardQuestionAnswerModel
    var body: some View {
        ZStack {
            // Front View (Question)
            if !tempData.isFlipped {
                CardSideView(text: tempData)
            } else {
                CardSideView(text: tempData)
                    .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0)) // Back side flip
            }
        }
        .frame(height: UIScreen.main.bounds.height / 2.5)
        .frame(maxWidth: .infinity)
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.6)) {
                tempData.isFlipped.toggle()
            }
        }
        .rotation3DEffect(.degrees(tempData.isFlipped ? 180 : 0), axis: (x: 0, y: 1, z: 0)) // Flip animation
    }
}

struct CardSideView: View {
    var text: FlashcardQuestionAnswerModel

    var body: some View {
        ZStack {
            
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.white)
            
            VStack {
                Spacer()
                
                Text(text.isFlipped ? text.answer : text.question)
                    .font(.title2)
                    .multilineTextAlignment(.center)
                    .padding()
                Spacer()
                
                Text("Tap to flip")
                    .font(.caption)
                    .foregroundStyle(.black.opacity(0.7))
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding(.top, 10)
                    .opacity(text.isFlipped ? 0 : 1)
                    .padding(.bottom)
            }
        }
    }
}

#Preview {
    NavigationStack {
        Flashcard(navigationTitle: "Data Analytics", flashcardId: "", studySetId: "", isAlreadyAddedToLibrary: false)
    }
}
