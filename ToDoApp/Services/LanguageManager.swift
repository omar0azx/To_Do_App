//
//  LanguageManager.swift
//  ToDoApp
//
//  Created by omar alzhrani on 05/02/1447 AH.
//

import Foundation

class LanguageManager: ObservableObject {
    @Published var current: String = Locale.current.language.languageCode?.identifier ?? "en" {
        didSet {
            UserDefaults.standard.set(current, forKey: "AppLanguage")
        }
    }

    init() {
        if let saved = UserDefaults.standard.string(forKey: "AppLanguage") {
            current = saved
        }
    }
    
    func localized(_ key: String) -> String {
        let path = Bundle.main.path(forResource: current, ofType: "lproj") ?? ""
        let bundle = Bundle(path: path) ?? .main
        return NSLocalizedString(key, bundle: bundle, comment: "")
    }
}
