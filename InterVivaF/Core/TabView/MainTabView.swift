//
//  MainTabView.swift
//  InterVivaF
//
//  Created by Gunjan Haldar on 24/03/25.
//

import SwiftUI

struct MainTabView: View {

    @State var selectedTab = 0
    @State var addStudySet = false
    @State var studyBot = false

    var body: some View {
        NavigationStack {
            ZStack {

                ZStack {
                    if selectedTab == 0 {
                        Home()
                    } else if selectedTab == 1 {
                        Explore()
                    } else if selectedTab == 2 {
                        Library()
                    } else if selectedTab == 3 {
                        Account()
                    }
                }
                .overlay(
                    VStack {

                        HStack {

                            Spacer()

                            Image(systemName: "plus")
                                .foregroundStyle(.white)
                                .font(.title)
                                .padding()
                                .background(.green, in: .circle)
                                .onTapGesture {
                                    addStudySet.toggle()
                                }
                        }
                        .padding()
                        .offset(y: selectedTab == 2 ? 0 : 90)
                        .opacity(selectedTab == 2 ? 1 : 0)
                        .animation(.default, value: selectedTab)

                        customTabBar
                        
                    }, alignment: .bottom
                )
                .overlay(
                    VStack {

                        HStack {

                            Spacer()

                            Image(systemName: "apple.intelligence")
                                .foregroundStyle(.white)
                                .font(.title)
                                .padding()
                                .background(.green, in: .circle)
                                .onTapGesture {
                                    studyBot.toggle()
                                }
                        }
                        .padding()
                        .offset(y: selectedTab == 0 ? 0 : 90)
                        .opacity(selectedTab == 0 ? 1 : 0)
                        .animation(.default, value: selectedTab)

                        customTabBar
                        
                    }, alignment: .bottom
                )
            }
            .ignoresSafeArea(.container, edges: .bottom)
            .sheet(isPresented: $addStudySet) {
                AddStudySetView()
            }
            .fullScreenCover(isPresented: $studyBot) {
                ChatView()
            }
            .navigationBarBackButtonHidden(true)
        }
    }

    var customTabBar: some View {
        HStack {
            VStack {
                Image(systemName: selectedTab == 0 ? "house.fill" : "house")
                    .font(.title2)
                Text("Home")
                    .font(.footnote)
            }
            .fontWeight(selectedTab == 0 ? .medium : .regular)
            .foregroundStyle(
                selectedTab == 0 ? Color.green : Color.gray.opacity(0.5)
            )
            .frame(maxWidth: .infinity)
            .onTapGesture {
                selectedTab = 0
            }
            .animation(.default, value: selectedTab)

            VStack {
                Image(systemName: selectedTab == 1 ? "safari.fill" : "safari")
                    .font(.title2)
                Text("Explore")
                    .font(.footnote)
            }
            .fontWeight(selectedTab == 1 ? .medium : .regular)
            .foregroundStyle(
                selectedTab == 1 ? Color.green : Color.gray.opacity(0.5)
            )
            .frame(maxWidth: .infinity)
            .onTapGesture {
                selectedTab = 1
            }
            .animation(.default, value: selectedTab)

            VStack {
                Image(
                    systemName: selectedTab == 2
                        ? "square.grid.2x2.fill" : "square.grid.2x2"
                )
                .font(.title2)
                Text("Library")
                    .font(.footnote)
            }
            .fontWeight(selectedTab == 2 ? .medium : .regular)
            .foregroundStyle(
                selectedTab == 2 ? Color.green : Color.gray.opacity(0.5)
            )
            .frame(maxWidth: .infinity)
            .onTapGesture {
                selectedTab = 2
            }
            .animation(.default, value: selectedTab)

            VStack {
                Image(systemName: selectedTab == 3 ? "person.fill" : "person")
                    .font(.title2)
                Text("Account")
                    .font(.footnote)
            }
            .fontWeight(selectedTab == 3 ? .medium : .regular)
            .foregroundStyle(
                selectedTab == 3 ? Color.green : Color.gray.opacity(0.5)
            )
            .frame(maxWidth: .infinity)
            .onTapGesture {
                selectedTab = 3
            }
            .animation(.default, value: selectedTab)
        }
        .padding()
        .padding(.bottom, 4)
        .background(.white)
    }
}

#Preview {
    MainTabView()
}
