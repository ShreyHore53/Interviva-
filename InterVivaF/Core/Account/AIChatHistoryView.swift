//
//  AIChatHistoryView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 06/05/25.
//

import SwiftUI

struct AIChatHistoryView: View {
    
    @StateObject var vm = AIChatHistoryViewModel()
    
    var body: some View {
        ZStack {
            Color.gray.opacity(0.2).ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                ForEach(vm.arr) { ele in
                    NavigationLink {
                        ChatView(chatId: ele.id)
                    } label: {
                        historyRow(title: "AI Chatbot History", date: ele.createdAt.description)
                    }
                }
            }
            
            if vm.isLoading {
                ProgressView()
            }
        }
        .navigationTitle("Chatbot History")
        .toolbarTitleDisplayMode(.large)
        .onAppear() {
            Task {
                await vm.fetchAllTheChatHistory()
            }
        }
    }
    
    func historyRow(title: String, date: String) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(title)
                
                Spacer()
                
                Image(systemName: "ellipsis")
                    .rotationEffect(.degrees(90))
            }
            
            Text(date)
                .font(.caption)
                .foregroundStyle(.gray.opacity(0.7))
        }
        .padding()
        .background(.white)
        .cornerRadius(5)
        .padding(.horizontal)
    }
}

#Preview {
    AIChatHistoryView()
}
