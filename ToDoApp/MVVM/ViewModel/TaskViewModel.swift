//
//  TaskViewModel.swift
//  ToDoApp
//
//  Created by omar alzhrani on 04/02/1447 AH.
//

import Foundation

class TaskViewModel: ObservableObject {
    @Published var tasks: [Task] = []
    
    init() {
        loadTasks()
    }
    
    func loadTasks() {
        tasks = DataService.shared.fetchNotes()
    }
    
    func addTask(title: String, details: String) {
        guard !title.isEmpty else { return }
        
        TimeService().fetchCurrentTime { time in
            DispatchQueue.main.async {
                let dateText = time ?? Date().formattedString
                DataService.shared.insertNote(title: title, details: details, date: dateText)
                self.loadTasks()
            }
        }
    }
    
    func deleteTask(id: Int) {
        DataService.shared.deleteNote(noteID: Int64(id))
        loadTasks()
    }
    
    func updateTask(id: Int, newTitle: String, newDetails: String) {
        DataService.shared.updateNote(noteID: Int64(id), newTitle: newTitle, newDetails: newDetails)
        loadTasks()
    }
}
