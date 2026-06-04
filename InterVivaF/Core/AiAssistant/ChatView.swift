//
//  ChatView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 13/04/25.
//

import SwiftUI

struct ChatView: View {
    
    @StateObject var vm = ChatViewModel()
    @State var textFieldText = ""
    @Environment(\.dismiss) var dissmiss
    @State var showPopup: Bool = false
    @State var chatId: String?
    
    var body: some View {
        ZStack {
            
            Color.gray.opacity(0.2).ignoresSafeArea()
            
            VStack(spacing: 0) {
                
                VStack {
                    Text("Chat with StudyBot")
                        .font(.title2)
                        .fontWeight(.semibold)
                }
                .frame(maxWidth: .infinity)
                .overlay(
                    HStack {
                        Button {
                            if chatId == nil {
                                showPopup = true
                            } else {
                                dissmiss()
                            }
                            
                        } label: {
                            Image(systemName: "arrow.left")
                        }
                        
                        Spacer()

                        Button {

                        } label: {
                            Image(systemName: "ellipsis")
                                .fontWeight(.bold)
                                .rotationEffect(.degrees(90))
                        }

                    }
                    .font(.title2)
                    .padding(.horizontal)
                )
                
                ScrollViewReader { proxy in
                    ScrollView(showsIndicators: false) {
                        VStack {
                            ForEach(vm.messageArr) { ele in
                                HStack {
                                    if ele.role == "user" {
                                        Spacer()
                                    }
                                    
                                    if ele.role == "assistant" {
                                        AssistantsResponseCard(text: ele.messageContent)
                                    } else {
                                        Text(ele.messageContent)
                                            .foregroundStyle(.white)
                                            .padding()
                                            .background(.green)
                                            .cornerRadius(5)
                                    }
                                    
                                    if ele.role == "assistant" {
                                        Spacer()
                                    }
                                }
                                .id(ele.id) // 👈 make sure each message has a unique .id
                            }
                        }
                        .padding([.bottom, .top])
                    }
                    .padding([.horizontal, .top])
                    .onChange(of: vm.messageArr.count) { _ in
                        // Scroll to the last message when the count changes
                        if let last = vm.messageArr.last {
                            withAnimation {
                                proxy.scrollTo(last.id, anchor: .bottom)
                            }
                        }
                    }
                }

                
                HStack {
                    
                    TextField("Ask me anything...", text: $textFieldText)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 5)
                                .fill(.gray.opacity(0.2))
                        )
                    
                    Button {
                        
                        vm.messageArr.append(
                            AIChatsModel(
                                id: UUID().uuidString,
                                messageContent: textFieldText,
                                role: "user",
                                timestamp: Date()
                            )
                        )
                        
                        Task {
                            await vm.generateResponse(text: textFieldText)
                            
                            textFieldText = ""
                        }
                        
                        
                    } label: {
                        Image(systemName: "paperplane.fill")
                            .font(.title2)
                            .foregroundStyle(.white)
                            .padding(12)
                            .background(
                                .green, in: Circle()
                            )
                    }
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 20)
                .background(.white)
                
            }
            .ignoresSafeArea(.container, edges: .bottom)
            
            if vm.messageArr.count == 0 {
                VStack(spacing: 15) {
                    Image(systemName: "apple.intelligence")
                        .font(.system(size: ScreenSize.width * 0.2))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [.blue, .purple],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing)
                        )
                    
                    Text("Ask me anything you want, I am here to solve your doubts. Treate me as your personal assistant.")
                        .font(.title2)
                        .multilineTextAlignment(.center)
                }
                
            }
        }
        .onAppear() {
            if chatId != nil {
                Task {
                    await vm.fetchChatbotHistory(chatId: chatId ?? "")
                }
            }
        }
        .alert(isPresented: $showPopup) {
            Alert(
                title: Text(
                    "Do you want to save this conversation?"
                ),
                primaryButton: .default(Text("Save"), action: {
                    Task {
                        await vm.saveAIChatsToHistory()
                        dissmiss()
                    }
                }),
                secondaryButton: .destructive(Text("Don't Save"), action: {
                    dissmiss()
                })
            )
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    ChatView()
}
