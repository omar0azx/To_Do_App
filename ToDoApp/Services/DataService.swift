//
//  DataService.swift
//  ToDoApp
//
//  Created by omar alzhrani on 04/02/1447 AH.
//

import Foundation
import SQLite

class DataService {
    static let shared = DataService()
    
    private var db: Connection!
    private let notes = Table("notes")
    private let id = Expression<Int64>("id")
    private let title = Expression<String>("title")
    private let details = Expression<String>("details")
    private let date = Expression<String>("date")
    
    private init() {
        do {
            let path = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true).first!
            db = try Connection("\(path)/notes.sqlite3")
            
            try db.run(notes.create(ifNotExists: true) { t in
                t.column(id, primaryKey: .autoincrement)
                t.column(title)
                t.column(details)
                t.column(date)
            })
        } catch {
            print("Database error: \(error)")
        }
    }
    
    func insertNote(title: String, details: String, date: String) {
        do {
            let insert = notes.insert(self.title <- title, self.details <- details, self.date <- date)
            try db.run(insert)
            print("Successfully inserted note: \(insert)")
        } catch {
            print("Insert error: \(error)")
        }
    }
    
    func fetchNotes() -> [Task] {
        var allNotes: [Task] = []
        do {
            for note in try db.prepare(notes) {
                allNotes.append(Task(
                    id: Int(note[id]),
                    title: note[title],
                    details: note[details],
                    date: note[date]
                ))
                print("These are all notes: \(allNotes)")
            }
        } catch {
            print("Fetch error: \(error)")
        }
        return allNotes
    }
    
    func deleteNote(noteID: Int64) {
        do {
            let target = notes.filter(id == noteID)
            try db.run(target.delete())
            print("Successfully deleted note with id: \(noteID)")
        } catch {
            print("Delete error: \(error)")
        }
    }
    
    func updateNote(noteID: Int64, newTitle: String, newDetails: String) {
        do {
            let target = notes.filter(id == noteID)
            try db.run(target.update(title <- newTitle, details <- newDetails))
            print("Successfully updated note with id: \(noteID)")
        } catch {
            print("Update error: \(error)")
        }
    }
}
