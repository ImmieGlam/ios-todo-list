//
//  ContentView.swift
//  TodoList
//
//  Created by Emilia Zec on 2024-01-19.
//

import SwiftUI

struct ContentView: View {
    @State private var todos = [
        Todo(title: "Finish app", category: "School"),
        Todo(title: "Grocery shopping", category: "Personal")
    ]
    @State private var textInput = ""
    @State private var selectedCategory = ""
    @State private var todoCategory = ""
    
    var filteredTodos: [Todo] {
        if selectedCategory == "All" {
            return todos
        }
        return todos.filter {
            $0.category == selectedCategory
        }
    }

    var body: some View {
        VStack {
            Picker("Filter by Cateogry", selection: $selectedCategory) {
                Text("All").tag("All")
                Text("Work").tag("Work")
                Text("School").tag("School")
                Text("Personal").tag("Personal")
                Text("Other").tag("Other")

            }
            .pickerStyle(SegmentedPickerStyle())
            
            List {
                ForEach(filteredTodos) { todo in
                    HStack {
                        Image(systemName: todo.isDone ? "checkmark.circle" : "circle")
                        Text(todo.title)
                        Spacer()
                        Text(todo.category)
                    }
                    .onTapGesture {
                        if let index = todos.firstIndex(where: { $0.id == todo.id }) {
                            todos[index].isDone.toggle()
                        }
                    }
                }
                .onDelete(perform: { indexSet in
                    indexSet.forEach { index in
                        let todo = filteredTodos [index]
                        todos.remove(at: todos.firstIndex(where: {$0.id == todo.id}) ?? 0)
                    }
                })
                
                HStack {
                    Picker("Select category", selection: $todoCategory) {
                        Text("").tag("")
                        Text("All").tag("All")
                        Text("Work").tag("Work")
                        Text("School").tag("School")
                        Text("Personal").tag("Personal")
                        Text("Other").tag("Other")

                    }
                    TextField("Enter new todo...", text: $textInput)
                    
                }
                .onSubmit {
                    todos.append(Todo(title: textInput, category: todoCategory))
                    textInput = ""
                    todoCategory = ""
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
