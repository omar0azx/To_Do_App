//
//  AddTaskView.swift
//  ToDoApp
//
//  Created by omar alzhrani on 03/02/1447 AH.
//

import SwiftUI

enum TaskMode {
    case add
    case edit
}

struct AddTaskView: View {
    @EnvironmentObject var lang: LanguageManager
    
    @ObservedObject var viewModel: TaskViewModel
    
    @Environment(\.dismiss) var dismiss
    
    var mode: TaskMode = .add
    var existingTask: Task?
    
    @State private var title = ""
    @State private var details = ""
    @State private var showError = false
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text(lang.localized("task_title"))) {
                    TextField(lang.localized("please_enter_title"), text: $title)
                }
                
                Section(header: Text(lang.localized("task_details"))) {
                    TextField(lang.localized("please_enter_details"), text: $details)
                }
                
                if showError {
                    Text(lang.localized("please_enter_title"))
                        .foregroundColor(.red)
                }
                
                Button(mode == .add ? lang.localized("add_task") : lang.localized("edit_task")) {
                    if title.isEmpty {
                        showError = true
                    } else {
                        if mode == .add {
                            viewModel.addTask(title: title, details: details)
                        } else if let task = existingTask {
                            viewModel.updateTask(id: task.id, newTitle: title, newDetails: details)
                        }
                        dismiss()
                    }
                }
            }
            .navigationTitle(mode == .add ? lang.localized("add_task") : lang.localized("edit_task"))
            .onAppear {
                if let task = existingTask {
                    title = task.title
                    details = task.details
                }
            }
            .environment(\.layoutDirection, lang.current == "ar" ? .rightToLeft : .leftToRight)
        }
    }
}
