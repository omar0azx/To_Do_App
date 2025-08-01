//
//  TimeService.swift
//  ToDoApp
//
//  Created by omar alzhrani on 03/02/1447 AH.
//

import Foundation

class TimeService {
    func fetchCurrentTime(completion: @escaping (String?) -> Void) {
        let url = URL(string: "https://worldtimeapi.org/api/timezone/Asia/Riyadh")!
        
        URLSession.shared.dataTask(with: url) { data, _, _ in
            if let data = data,
               let text = String(data: data, encoding: .utf8) {
                completion(text)
            } else {
                completion(nil)
            }
        }.resume()
    }
}
