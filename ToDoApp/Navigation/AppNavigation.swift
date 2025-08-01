//
//  AppNavigation.swift
//  ToDoApp
//
//  Created by omar alzhrani on 03/02/1447 AH.
//

import SwiftUI

struct AppNavigation: View {
    @EnvironmentObject var lang: LanguageManager
    
    @State private var showMenu = false
    @State private var selectedPage = 0

    var body: some View {
        ZStack {
            
            Group {
                if selectedPage == 0 {
                    TaskListView()
                } else {
                    SettingsView()
                }
            }
            .environmentObject(lang)
            .disabled(showMenu)
            .overlay(
                VStack {
                    HStack {
                        Button(action: {
                            withAnimation {
                                showMenu.toggle()
                            }
                        }) {
                            Image(systemName: "line.horizontal.3")
                                .font(.title)
                                .padding()
                        }
                        Spacer()
                    }
                    Spacer()
                }
            )
            
            if showMenu {
                HStack {
                    VStack(alignment: .leading, spacing: 30) {
                        Button(action: {
                            selectedPage = 0
                            withAnimation { showMenu = false }
                        }) {
                            Label(lang.localized("tasks_title"), systemImage: "list.bullet")
                                .font(.headline)
                        }
                        
                        Button(action: {
                            selectedPage = 1
                            withAnimation { showMenu = false }
                        }) {
                            Label(lang.localized("settings"), systemImage: "gear")
                                .font(.headline)
                        }
                        
                        Spacer()
                    }
                    .padding(.top, 100)
                    .padding(.leading, 20)
                    .frame(width: 200)
                    .background(Color(.systemGray5))
                    .edgesIgnoringSafeArea(.all)
                    
                    Spacer()
                }
                .transition(.move(edge: .leading))
            }
        }
        .environment(\.layoutDirection, lang.current == "ar" ? .rightToLeft : .leftToRight)
    }
}

#Preview {
    AppNavigation()
        .environmentObject(LanguageManager())
}

