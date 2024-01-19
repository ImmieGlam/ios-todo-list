//
//  Todo.swift
//  TodoList
//
//  Created by Emilia Zec on 2024-01-19.
//

import Foundation

struct Todo: Identifiable {
    let id = UUID().uuidString
    let title: String
    var isDone = false
    var category: String
}
