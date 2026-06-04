//
//  TipsForYouDetailView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 19/04/25.
//

import SwiftUI

struct TipsForYouModel: Identifiable {
    var id: String?
    var imageName: String
    var title: String
    var bgColor: String
    var btnColor: String
    var showButton: Bool
    var name: String
    var position: String
    var desctiption: String
}

struct TipsForYouDetailView: View {
    
    @State var tipsForYouModel: TipsForYouModel
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 20) {
                TipsForYouCard(
                    imageName: tipsForYouModel.imageName,
                    title: tipsForYouModel.title,
                    bgColor: CustomEnumForColor(rawValue: tipsForYouModel.bgColor)?.color ?? .red,
                    btnColor: CustomEnumForColor(rawValue: tipsForYouModel.btnColor)?.color ?? .red,
                    showButton: false,
                    name: tipsForYouModel.name,
                    position: tipsForYouModel.position
                )
                
                
                Text(tipsForYouModel.title)
                    .font(.title2)
                    .fontWeight(.semibold)
                
                Text(tipsForYouModel.desctiption)
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    TipsForYouDetailView(
        tipsForYouModel: TipsForYouModel(
            imageName: "",
            title: "",
            bgColor: "red",
            btnColor: "red",
            showButton: false,
            name: "",
            position: "",
            desctiption: ""
        )
    )
}
