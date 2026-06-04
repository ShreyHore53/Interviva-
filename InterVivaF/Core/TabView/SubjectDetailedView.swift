//
//  SubjectDetailedView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 05/04/25.
//

import SwiftUI

enum SubjectDetailBottomButton {
    case addNew, addToLibrary
}

struct SubjectDetailedView: View {

    @State var studySet: StudySetModel
    @State var selectedIndex: Int = 0
    @State var addNew: Bool = false
    @State var flashcardWithAI = false
    @State var exerciseWithAI = false
    @State var flashcardWithAITextFieldText: [String] = ["", ""]
    @State var exerciseWithAITextFieldText: [String] = ["", ""]
    @Namespace var namespace
    @State var progressPrecentage: Int = 8
    @Environment(\.dismiss) var dismiss
    
    @StateObject var vm = SubjectDetailedViewModel()
    
    @State var flashcardFullScreenWithAi = false
    @State var flashcardFullScreen = false
    
    @State var exerciseFullScreenWithAi = false
    @State var exerciseFullScreen = false
    
    @StateObject var libraryVM = LibraryDetailViewModel()
    @State var bottomButton: SubjectDetailBottomButton?
    @State var isAlreadyAddedToLibrary = false
    

    var body: some View {
        ZStack {
            Color.gray.opacity(0.2).ignoresSafeArea()
            VStack {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 40) {
                        materialAndYourProgress
                        
                        if selectedIndex == 0 {
                            VStack {
                                HStack {
                                    Text("Flashcards (\(vm.flashcardArr.count))")
                                        .font(.headline)

                                    Spacer()

                                    NavigationLink {
                                        FlashcardViewAllView(
                                            flashcardArr: vm.flashcardArr,
                                            studySetId: studySet.id,
                                            isAlreadyAddedToLibrary: isAlreadyAddedToLibrary
                                        )
                                    } label: {
                                        HStack {
                                            Text("View All")

                                            Image(systemName: "arrow.right")
                                        }
                                        .foregroundStyle(.green)
                                    }


                                }
                                
                                if vm.flashcardArr.count == 0 {
                                    ProgressView()
                                }

                                ForEach(vm.flashcardArr.prefix(2)) { ele in
                                    NavigationLink {
                                        Flashcard(
                                            navigationTitle: ele.flashcardTitle,
                                            flashcardId: ele.id ?? "",
                                            studySetId: studySet.id,
                                            isAlreadyAddedToLibrary: isAlreadyAddedToLibrary,
                                            studySet: studySet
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

                            VStack {
                                HStack {
                                    Text("Exercises (\(vm.exerciseArr.count))")
                                        .font(.headline)

                                    Spacer()

                                    NavigationLink {
                                        ExerciseViewAllView(
                                            exerciseArr: vm.exerciseArr,
                                            studySetId: studySet.id,
                                            isAlreadyAddedToLibrary: isAlreadyAddedToLibrary
                                        )
                                    } label: {
                                        HStack {
                                            Text("View All")

                                            Image(systemName: "arrow.right")
                                        }
                                        .foregroundStyle(.green)
                                    }

                                }
                                
                                if vm.exerciseArr.count == 0 {
                                    ProgressView()
                                }
                                
                                ForEach(vm.exerciseArr.prefix(2)) { ele in
                                    NavigationLink {
                                        Exercise(
                                            navigationTitle: ele.exerciseTitle,
                                            exerciseId: ele.id ?? "",
                                            studySetId: studySet.id,
                                            isAlreadyAddedToLibrary: isAlreadyAddedToLibrary,
                                            studySet: studySet
                                        )
                                    } label: {
                                        MiniSubjectCard(
                                            subjectTitle: ele.exerciseTitle,
                                            cardType: "questions",
                                            count: ele.exerciseCount,
                                            onEllipsisPressed: nil
                                        )
                                    }
                                }

                            }
                        } else {
                            
                            if isAlreadyAddedToLibrary {
                                VStack(spacing: 30) {
                                    ProgressCircle2(actualProgress: progressPrecentage)
                                    
                                    VStack {
                                        titlePercentage(title: "Learned", percentage: progressPrecentage, color: .green)
                                        
                                        titlePercentage(title: "Not learned", percentage: 100 - progressPrecentage, color: .gray.opacity(0.2))
                                    }
                                    
                                    HStack {
                                        Text("Recent")
                                            .font(.headline)

                                        Spacer()

                                        NavigationLink {
                                            RecentFlashcardAndExerciseViewAllView(
                                                recentFlashcardArr: vm.recentFlashcardArr,
                                                recentExerciseArr: vm.recentExerciseArr
                                            )
                                        } label: {
                                            HStack {
                                                Text("View All")

                                                Image(systemName: "arrow.right")
                                            }
                                            .foregroundStyle(.green)
                                        }

                                    }
                                    
                                    VStack {
                                        HStack {
                                            Text("Flashcards")
                                                .fontWeight(.medium)
                                            
                                            Spacer()
                                        }
                                        
                                        if vm.recentFlashcardArr.count == 0 {
                                            ProgressView()
                                        }
                                        
                                        VStack {
                                            
                                            ForEach(vm.recentFlashcardArr.prefix(2)) { ele in
                                                MiniSubjectCard(
                                                    subjectTitle: ele.flashcardTitle,
                                                    cardType: "flashcards",
                                                    count: ele.flashcardCount,
                                                    onEllipsisPressed: nil
                                                )
                                            }
                                            
                                        }
                                        
                                    }
                                    
                                    VStack {
                                        HStack {
                                            Text("Exercises")
                                                .fontWeight(.medium)
                                            
                                            Spacer()
                                        }
                                        
                                        if vm.recentExerciseArr.count == 0 {
                                            ProgressView()
                                        }
                                        
                                        VStack {
                                            
                                            ForEach(vm.recentExerciseArr.prefix(2)) { ele in
                                                MiniSubjectCard(
                                                    subjectTitle: ele.exerciseTitle,
                                                    cardType: "exercises",
                                                    count: ele.exerciseCount,
                                                    onEllipsisPressed: nil
                                                )
                                            }
                                            
                                        }
                                    }
                                }
                                .onAppear() {
                                    Task {
                                        vm.recentFlashcardArr = await RecentItemService.shared.fetchFlashcardFromRecent(studySetId: studySet.id)
                                        vm.recentExerciseArr = await RecentItemService.shared.fetchExerciseFromRecent(studySetId: studySet.id)
                                    }
                                }
                            } else {
                                Text("Add this study set to my library to see your progress, achievements and more., all the progress are calculated based on your performance in exercises, flashcards etc.")
                                    .multilineTextAlignment(.center)
                            }
                        }
                    }
                    .padding()
                }
            }
            .sheet(isPresented: $addNew) {
                addNewView
                    .presentationDetents([.fraction(0.6)])
                    .presentationDragIndicator(.visible)
            }
            .sheet(isPresented: $flashcardWithAI) {
                    generateFlashcardWithAI
                        .presentationDetents([.fraction(0.6)])
                        .presentationDragIndicator(.visible)
            }
            .sheet(isPresented: $exerciseWithAI) {
                generateExerciseWithAI
                    .presentationDetents([.fraction(0.6)])
                    .presentationDragIndicator(.visible)
            }
            .fullScreenCover(isPresented: $flashcardFullScreenWithAi) {
                CreateFlashcard(noOfFlashcardsNeeded: Int(flashcardWithAITextFieldText[1]) ?? 1, topicOfFlashcard: flashcardWithAITextFieldText[0], generateWithAi: true, studySet: studySet)
            }
            .fullScreenCover(isPresented: $flashcardFullScreen) {
                CreateFlashcard(noOfFlashcardsNeeded: 1, topicOfFlashcard: studySet.subjectTitle, generateWithAi: false, studySet: studySet)
            }
            .fullScreenCover(isPresented: $exerciseFullScreenWithAi) {
                CreateExercise(noOfExerciseNeeded: Int(exerciseWithAITextFieldText[1]) ?? 1, topicOfExerceise: exerciseWithAITextFieldText[0], generateWithAi: true, studySet: studySet)
            }
            .fullScreenCover(isPresented: $exerciseFullScreen) {
                CreateExercise(noOfExerciseNeeded: 1, topicOfExerceise: studySet.subjectTitle, generateWithAi: false, studySet: studySet)
            }
        }
        .navigationTitle(studySet.subjectTitle)
        .toolbarTitleDisplayMode(.large)
        .refreshable {
            Task {
                await vm.fetchFlashcards(studySetId: studySet.id)
                
                await vm.fetchExercise(studySetId: studySet.id)
            }
        }
        .onAppear() {
            Task {
                await libraryVM.getCurrentUser()
                
                isAlreadyAddedToLibrary = await libraryVM.checkIfUserAlreadyAddedStudySetToLibrary(studySet.id)
                
                await vm.fetchFlashcards(studySetId: studySet.id)
                
                await vm.fetchExercise(studySetId: studySet.id)
                
                if isAlreadyAddedToLibrary {
                    await RecentItemService.shared.addRecentStudySetToRecentArr(studySet: studySet)
                }
                
                if isAlreadyAddedToLibrary == false {
                    await vm.incrementViewCount(studySetId: studySet.id)
                }
            }
        }
        

        VStack {
            
            if bottomButton == .addNew {
                Button {
                    addNew.toggle()
                } label: {
                    
                    HStack {
                        Image(systemName: "plus")
                        Text("Add New")
                    }
                    .font(.title3)
                    .fontWeight(.medium)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(12)
                    .background(.green, in: Capsule())
                    .padding(8)
                }
            } else {
                Button {
                    Task {
                        libraryVM.getCurrentUser()
                        await libraryVM.AddStudySetToUserSpecificStudySetArr(studySet)
                        isAlreadyAddedToLibrary = true
                    }
                } label: {
                    
                    if isAlreadyAddedToLibrary {
                        HStack {
                            Image(systemName: "checkmark")
                            Text("Added To My Library")
                        }
                        .font(.title3)
                        .fontWeight(.medium)
                        .foregroundStyle(.green)
                        .frame(maxWidth: .infinity)
                        .padding(12)
                        .background(.green, in: Capsule().stroke(lineWidth: 2))
                        .padding(8)
                    } else {
                        HStack {
                            Image(systemName: "plus")
                            Text("Add To My Library")
                        }
                        .font(.title3)
                        .fontWeight(.medium)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(12)
                        .background(.green, in: Capsule())
                        .padding(8)
                    }
                    
                }
            }
            
        }

    }
    
    func titlePercentage(title: String, percentage: Int, color: Color) -> some View {
        HStack {
            RoundedRectangle(cornerRadius: 2)
                .frame(width: 15, height: 15)
                .foregroundStyle(color)
            
            Text(title)
            
            Spacer()
            
            Text("\(percentage)%")
        }
    }

    var materialAndYourProgress: some View {
        ZStack(alignment: .leading) {
            HStack(spacing: 0) {
                Color.clear
                    .frame(width: UIScreen.main.bounds.width / 2 - 32, height: 40)
                    .background(Color.green)
                    .cornerRadius(10)
                    .matchedGeometryEffect(id: "tabBackground", in: namespace)
                    .offset(x: selectedIndex == 1 ? UIScreen.main.bounds.width / 2 - 5 : 2)
            }

            HStack(spacing: 0) {
                Text("Material")
                    .font(.footnote)
                    .fontWeight(.semibold)
                    .foregroundStyle(selectedIndex == 0 ? .white : .black)
                    .frame(maxWidth: .infinity)
                    .padding(12)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        withAnimation {
                            selectedIndex = 0
                        }
                    }

                Text("Your Progress")
                    .font(.footnote)
                    .fontWeight(.semibold)
                    .foregroundStyle(selectedIndex == 1 ? .white : .black)
                    .frame(maxWidth: .infinity)
                    .padding(12)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        withAnimation {
                            selectedIndex = 1
                        }
                    }
            }
        }
        .frame(height: 44)
        .padding(2)
        .background(Color.white)
        .cornerRadius(10)
    }

    var addNewView: some View {
        VStack(spacing: 30) {
            Text("Add New")
                .font(.title2)
                .fontWeight(.semibold)
            
            Divider()
            
            VStack(alignment: .leading) {
                
                Text("Flashcard")
                    .fontWeight(.semibold)
                
                Button {
                    addNew = false
                    flashcardFullScreen = true
                } label: {
                    HStack {
                        Image(systemName: "plus")
                        
                        Text("Create Manually")
                            .fontWeight(.medium)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(
                        Capsule()
                            .stroke(lineWidth: 2)
                            .foregroundStyle(.gray.opacity(0.3))
                    )
                }
                
                Button {
                    addNew = false
                    flashcardWithAI = true
                } label: {
                    HStack {
                        Image(systemName: "wand.and.stars")
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.blue, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .fontWeight(.bold)
                        
                        Text("Generate with AI")
                            .foregroundStyle(.black)
                            .fontWeight(.medium)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(
                        Capsule()
                            .stroke(lineWidth: 2)
                            .foregroundStyle(.gray.opacity(0.3))
                    )
                }
            }
            
            
            VStack(alignment: .leading) {
                
                Text("Exercise")
                    .fontWeight(.semibold)
                
                Button {
                    addNew = false
                    exerciseFullScreen = true
                } label: {
                    HStack {
                        Image(systemName: "plus")
                        
                        Text("Create Manually")
                            .fontWeight(.medium)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(
                        Capsule()
                            .stroke(lineWidth: 2)
                            .foregroundStyle(.gray.opacity(0.3))
                    )
                }
                
                
                Button {
                    addNew = false
                    exerciseWithAI = true
                } label: {
                    HStack {
                        Image(systemName: "wand.and.stars")
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [.blue, .purple],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .fontWeight(.bold)
                        
                        Text("Generate with AI")
                            .foregroundStyle(.black)
                            .fontWeight(.medium)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(
                        Capsule()
                            .stroke(lineWidth: 2)
                            .foregroundStyle(.gray.opacity(0.3))
                    )
                }
            }
        }
        .padding()
    }
    
    var generateFlashcardWithAI: some View {
        VStack(spacing: 20) {
            Text("Generate Flashcards With AI")
                .font(.title2)
                .fontWeight(.semibold)
                .padding(.top)
            
            Divider()
            
            VStack(alignment: .leading) {
                Text("Enter topics, keywords or paste text")
                    .fontWeight(.medium)
                
                TextEditor(text: $flashcardWithAITextFieldText[0])
                    .frame(height: 100)
                    .padding()
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
            }
            
            VStack(alignment: .leading) {
                Text("Number of flashcards")
                    .fontWeight(.medium)
                
                TextField("15", text: $flashcardWithAITextFieldText[1])
                    .padding()
                    .background(
                        .gray.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10))
            }
            
            Divider()
            
            HStack {
                Button {
                    flashcardWithAI = false
                } label: {
                    Text("Cancel")
                        .font(.callout)
                        .fontWeight(.semibold)
                        .foregroundStyle(.green)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.green.opacity(0.15), in: Capsule())
                }
                
                
                Button {
                    flashcardWithAI = false
                    flashcardFullScreenWithAi = true
                } label: {
                    Text("Generate")
                        .font(.callout)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.green, in: Capsule())
                }
            }
        }
        .padding()
    }
    
    var generateExerciseWithAI: some View {
        VStack(spacing: 20) {
            Text("Generate Exercise With AI")
                .font(.title2)
                .fontWeight(.semibold)
                .padding(.top)
            
            Divider()
            
            VStack(alignment: .leading) {
                Text("Enter topics, keywords or paste text")
                    .fontWeight(.medium)
                
                TextEditor(text: $exerciseWithAITextFieldText[0])
                    .frame(height: 100)
                    .padding()
                    .background(.gray.opacity(0.2))
                    .cornerRadius(10)
            }
            
            VStack(alignment: .leading) {
                Text("Number of exercise questions")
                    .fontWeight(.medium)
                
                TextField("10", text: $exerciseWithAITextFieldText[1])
                    .padding()
                    .background(
                        .gray.opacity(0.2),
                        in: RoundedRectangle(cornerRadius: 10))
            }
            
            Divider()
            
            HStack {
                Button {
                    exerciseWithAI = false
                } label: {
                    Text("Cancel")
                        .font(.callout)
                        .fontWeight(.semibold)
                        .foregroundStyle(.green)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.green.opacity(0.15), in: Capsule())
                }
                
                Button {
                    exerciseWithAI = false
                    exerciseFullScreenWithAi = true
                } label: {
                    Text("Generate")
                        .font(.callout)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(.green, in: Capsule())
                }
            }
        }
        .padding()
    }
}

#Preview {
    NavigationStack {
        SubjectDetailedView(
            studySet: StudySetModel(
                id: "",
                subjectTitle: "Hadoop",
                flashcardCount: 0,
                exerciseCount: 0,
                accentColor: CustomEnumForColor(rawValue: "red") ?? .red,
                caseType: CaseType(rawValue: "by_you") ?? .byYou,
                visiblity: VisiblityType(rawValue: "is_public") ?? .isPublic,
                totalViewed: 0,
                showProgress: false,
                progress: 0,
                subject: "Big Data",
                createdBy: ""
            ), bottomButton: .addToLibrary
        )
    }
}
