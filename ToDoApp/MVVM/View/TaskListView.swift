//
//  TaskListView.swift
//  ToDoApp
//
//  Created by omar alzhrani on 03/02/1447 AH.
//

import SwiftUI

struct TaskListView: View {
   
    @EnvironmentObject var lang: LanguageManager
    
    @StateObject var viewModel = TaskViewModel()
    @State private var showAddView = false
    @State private var showDeleteAlert = false
    @State private var taskToDelete: Task?
    @State private var selectedTask: Task?
    
    var body: some View {
        NavigationView {
            VStack {
                if viewModel.tasks.isEmpty {
                    Spacer()
                    Text(lang.localized("no_tasks"))
                        .foregroundColor(.gray)
                    Spacer()
                } else {
                    List {
                        ForEach(viewModel.tasks, id: \.id) { task in
                            VStack(alignment: .leading) {
                                Text(task.title).font(.headline)
                                Text(task.details).font(.subheadline)
                                Text(task.date).font(.caption).foregroundColor(.gray)
                            }
                            .contentShape(Rectangle())
                            .onTapGesture {
                                selectedTask = task
                            }
                            .swipeActions {
                                Button(role: .destructive) {
                                    taskToDelete = task
                                    showDeleteAlert = true
                                } label: {
                                    Label(lang.localized("delete"), systemImage: "trash")
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle(lang.localized("task_title"))
            .toolbar {
                Button(action: {
                    selectedTask = nil
                    showAddView = true
                    
                }) {
                    Image(systemName: "plus")
                }
            }
            .sheet(isPresented: $showAddView) {
                addTaskSheet()
            }

            .sheet(item: $selectedTask) { task in
                editTaskSheet(task: task)
            }
            .alert(isPresented: $showDeleteAlert) {
                Alert(
                    title: Text(lang.localized("delete_confirm")),
                    message: Text(lang.localized("delete_message")),
                    primaryButton: .destructive(Text(lang.localized("delete"))) {
                        if let task = taskToDelete {
                            viewModel.deleteTask(id: task.id)
                        }
                    },
                    secondaryButton: .cancel()
                )
            }
        }
    }
    
    func addTaskSheet() -> some View {
            AddTaskView(viewModel: viewModel, mode: .add)
        }
    func editTaskSheet(task: Task) -> some View {
            AddTaskView(viewModel: viewModel, mode: .edit, existingTask: task)
        }
}

