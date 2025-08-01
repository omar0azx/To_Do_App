//
//  Date+Extension.swift
//  ToDoApp
//
//  Created by omar alzhrani on 07/02/1447 AH.
//

import Foundation

extension Date {
    var formattedString: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: self)
    }
}
