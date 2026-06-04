//
//  SubjectCard.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 14/01/25.
//

import SwiftUI

enum CaseType: String, Codable {
    case byYou = "by_you"
    case community = "community"

    var description: String {
        switch self {
        case .byYou: return "By you"
        case .community: return "Community"
        }
    }

    var iconName: String {
        switch self {
        case .byYou: return "person"
        case .community: return "person.3"
        }
    }
}

enum VisiblityType: String, Codable {
    case isPublic = "is_public"
    case isPrivate = "is_private"

    var iconName: String {
        switch self {
        case .isPublic: return "globe"
        case .isPrivate: return "lock"
        }
    }

}

enum CustomEnumForColor: String, Codable {
    case red
    case blue
    case green
    case orange
    case purple
    case pink
    case yellow
    case teal
    case indigo
    case gray
    case brown
    case cyan
    case mint

    var color: Color {
        switch self {
        case .red: return .red
        case .blue: return .blue
        case .green: return .green
        case .orange: return .orange
        case .purple: return .purple
        case .pink: return .pink
        case .yellow: return .yellow
        case .teal: return .teal
        case .indigo: return .indigo
        case .gray: return .gray
        case .brown: return .brown
        case .cyan: return .cyan
        case .mint: return .mint
        }
    }
}


struct SubjectCard: View {

    var subjecTitle: String = "Artificial Intelligence"
    var flashcards: Int = 34
    var exercises: Int = 67
    var caseType: CaseType = .byYou
    var visibilityType: VisiblityType = .isPrivate
    var totalViewed: Int? = nil
    var showProgress: Bool = true
    var progress: CGFloat = 0.79
    var accentColor: CustomEnumForColor = .red
    var onEllipsisPressed: (() -> Void)? = nil

    var body: some View {

        ZStack {

            // background card only for design purpose, if any UI changes then change in this card also
            
            VStack {
                HStack {
                    VStack(alignment: .leading, spacing: 10) {
                        Text(subjecTitle)
                            .foregroundStyle(.black)
                            .font(.title3)
                            .fontWeight(.semibold)

                        HStack {
                            Text("\(flashcards) flashcards")
                            Text(".")
                                .offset(y: -4)
                            Text("\(exercises) exercises")
                        }
                        .font(.footnote)
                        .foregroundStyle(.black.opacity(0.7))
                    }

                    Spacer()

                    if showProgress {
                        Circle()
                            .trim(from: 0.00, to: progress)
                            .rotation(Angle(degrees: -90))
                            .stroke(
                                style: StrokeStyle(
                                    lineWidth: 4, lineCap: .round)
                            )
                            .foregroundStyle(accentColor.color)
                            .frame(width: 50, height: 50)
                            .overlay(
                                Text("\(Int(progress * 100))%")
                            )
                    }
                }

                Divider()

                HStack {
                    HStack {
                        Image(systemName: caseType.iconName)

                        Text(caseType.description)
                    }
                    .font(.footnote)
                    .foregroundStyle(.black.opacity(0.7))
                    .padding(.horizontal, 13)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(lineWidth: 1)
                            .fill(.black.opacity(0.3))
                    )

                    Spacer()

                    HStack {

                        if let totalViewed {
                            Text("\(totalViewed)")
                                .font(.footnote)
                        }

                        Image(systemName: visibilityType.iconName)
                            .font(.title3)
                            .fontWeight(.medium)

                        Image(systemName: "ellipsis")
                            .font(.headline)
                            .rotationEffect(Angle(degrees: 90))
                            .padding(.leading, 4)
                    }
                    .padding(.vertical, 15)
                    .foregroundStyle(.black.opacity(0.6))

                }
            }
            .frame(width: 320, height: 150)
            .padding(.horizontal)
            .background(accentColor.color)
            .cornerRadius(10)
            .offset(x: -4)
            

//             foreground card which handles all the functionalities so please add functions to this vstack only
            
            VStack {
                HStack {
                    VStack(alignment: .leading, spacing: 10) {
                        Text(subjecTitle)
                            .foregroundStyle(.black)
                            .font(.title3)
                            .fontWeight(.semibold)

                        HStack {
                            Text("\(flashcards) flashcards")
                            Text(".")
                                .offset(y: -4)
                            Text("\(exercises) exercises")
                        }
                        .font(.footnote)
                        .foregroundStyle(.black.opacity(0.7))
                    }

                    Spacer()

                    if showProgress {
                        Circle()
                            .trim(from: 0.00, to: progress)
                            .rotation(Angle(degrees: -90))
                            .stroke(
                                style: StrokeStyle(
                                    lineWidth: 4, lineCap: .round)
                            )
                            .foregroundStyle(accentColor.color)
                            .frame(width: 50, height: 50)
                            .overlay(
                                Text("\(Int(progress * 100))%")
                            )
                            .background(
                                Circle()
                                    .trim(from: 0.00, to: 1.00)
                                    .rotation(Angle(degrees: -90))
                                    .stroke(
                                        style: StrokeStyle(
                                            lineWidth: 4, lineCap: .round)
                                    )
                                    .foregroundStyle(.gray.opacity(0.15))
                            )
                    }
                }

                Divider()

                HStack {
                    HStack {
                        Image(systemName: caseType.iconName)

                        Text(caseType.description)
                    }
                    .font(.footnote)
                    .foregroundStyle(.black.opacity(0.7))
                    .padding(.horizontal, 13)
                    .padding(.vertical, 10)
                    .background(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(lineWidth: 1)
                            .fill(.black.opacity(0.3))
                    )

                    Spacer()

                    HStack {

                        if let totalViewed {
                            Text("\(totalViewed)")
                                .font(.footnote)
                        }

                        Image(systemName: visibilityType.iconName)
                            .font(.title3)
                            .fontWeight(.medium)

                        Image(systemName: "ellipsis")
                            .font(.headline)
                            .rotationEffect(Angle(degrees: 90))
                            .padding(.leading, 4)
                            .padding(.horizontal, 1)
                            .padding(.vertical, 10)
                            .background(.black.opacity(0.001))
                            .onTapGesture {
                                onEllipsisPressed?()
                            }
                    }
                    .padding(.vertical, 15)
                    .foregroundStyle(.black.opacity(0.6))

                }
            }
            .frame(width: 320, height: 150)
            .padding(.horizontal)
            .background(.white)
            .cornerRadius(10)
        }
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.2).ignoresSafeArea()
        
//        SubjectCard(
//            subjecTitle: "Cell Biology",
//            flashcards: 45,
//            exercises: 20,
//            caseType: .byYou,
//            visibilityType: .isPrivate,
//            totalViewed: nil,
//            showProgress: true,
//            progress: 0.58,
//            accentColor: .green
//        )
//        
//        .padding()

        ScrollView(.horizontal) {
            HStack() {
                SubjectCard(
                    subjecTitle: "Cell Biology",
                    flashcards: 45,
                    exercises: 20,
                    caseType: .community,
                    visibilityType: .isPrivate,
                    totalViewed: nil,
                    showProgress: true,
                    progress: 0.58,
                    accentColor: .green
                )
                .padding()

                SubjectCard(
                    subjecTitle: "Microbiology",
                    flashcards: 246,
                    exercises: 163,
                    caseType: .community,
                    visibilityType: .isPublic,
                    totalViewed: nil,
                    showProgress: true,
                    progress: 0.52,
                    accentColor: .blue
                )
                .padding()

                SubjectCard(
                    subjecTitle: "Genetics",
                    flashcards: 39,
                    exercises: 16,
                    caseType: .community,
                    visibilityType: .isPublic,
                    totalViewed: 673,
                    showProgress: false,
                    progress: 0.39,
                    accentColor: .orange
                )
                .padding()
            }
        }
    }
}
