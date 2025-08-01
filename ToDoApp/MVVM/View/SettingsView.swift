//
//  SettingsView.swift
//  ToDoApp
//
//  Created by omar alzhrani on 05/02/1447 AH.
//

import SwiftUI

struct SettingsView: View {
    
    @EnvironmentObject var lang: LanguageManager
    @State private var isArabic = false
    
    var body: some View {
        NavigationView {
            Form {
                HStack {
                    Text(lang.localized("language"))
                    Spacer()
                    
                    HStack(spacing: 10) {
                        Text("EN")
                            .foregroundColor(isArabic ? .gray : .blue)
                        
                        Toggle("", isOn: Binding(
                            get: {
                                lang.current == "ar"
                            },
                            set: { newValue in
                                lang.current = newValue ? "ar" : "en"
                                isArabic = newValue
                            }
                        ))
                        .labelsHidden()
                        .toggleStyle(SwitchToggleStyle(tint: .blue))
                        .frame(width: 50)
                        
                        Text("AR")
                            .foregroundColor(isArabic ? .blue : .gray)
                    }
                }
            }
            .navigationTitle(lang.localized("settings"))
            .onAppear {
                isArabic = lang.current == "ar"
            }
        }
    }
}
