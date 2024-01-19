//
//  ContentView.swift
//  TodoList
//
//  Created by Emilia Zec on 2024-01-19.
//

import SwiftUI

struct ContentView: View {
    @State private var todos = [
        Todo(title: "Build an app", category: "Personal"),
        Todo(title: "Record the lecture", category: "Work")
    ]
    @State private var textInput = ""
    @State private var selectedCategory = "Personal"

    var body: some View {
        List {
            ForEach(todos) { todo in
                HStack {
                    Image(systemName: todo.isDone ? "checkmark.circle" : "circle")
                    Text("\(todo.title) - \(todo.category)")
                }
                .onTapGesture {
                    if let index = todos.firstIndex(where: { $0.id == todo.id }) {
                        todos[index].isDone.toggle()
                    }
                }
            }
            .onDelete(perform: { indexSet in
                indexSet.forEach { index in
                    todos.remove(at: index)
                }
            })
            HStack {
                Picker("Select category", selection: $selectedCategory) {
                    Text("Personal").tag("Personal")
                    Text("Work").tag("Work")
                    Text("School").tag("School")
                    Text("Other").tag("Other")
                }
                .pickerStyle(MenuPickerStyle())
                TextField("Enter new todo...", text: $textInput)
                    .onSubmit {
                        todos.append(Todo(title: textInput, category: selectedCategory))
                        textInput = ""
                    }
                
            }
        }
    }
}

#Preview {
    ContentView()
}
