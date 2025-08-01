//
//  ToDoAppApp.swift
//  ToDoApp
//
//  Created by omar alzhrani on 03/02/1447 AH.
//

import SwiftUI

@main
struct ToDoAppApp: App {
    @StateObject var lang = LanguageManager()

    var body: some Scene {
        WindowGroup {
            AppNavigation()
                .environmentObject(lang)
                .id(lang.current)
                .environment(\.layoutDirection, lang.current == "ar" ? .rightToLeft : .leftToRight)
        }
    }
}
