//
//  ToDoItem.swift
//  ToDoApp
//
//  Created by Macbook Pro on 08/12/2025.
//
import Foundation

struct ToDoItem: Identifiable, Codable{
    var id: UUID
    var title : String
    var description: String
    var isCompleted: Bool
    var priority: Priority
    var dueDate : Date? = nil
    var CompletedAt: Date?
    
    init(id: UUID = UUID(), title: String, description: String, isCompleted: Bool = false, priority: Priority = .medium, dueDate: Date? = nil, CompletedAt: Date? = nil) {
        self.id = id
        self.title = title
        self.description = description
        self.isCompleted = isCompleted
        self.priority = priority
        self.dueDate = dueDate
        self.CompletedAt = CompletedAt
    }
}


