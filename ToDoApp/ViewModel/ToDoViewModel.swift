//
//  ToDoViewModel.swift
//  ToDoApp
//
//  Created by Macbook Pro on 08/12/2025.
//

import Foundation
import Combine
import SwiftUI

class ToDoViewModel: ObservableObject{
    
    @Published var todos: [ToDoItem]{
        didSet{
            saveTodos()
        }
    }
    @Published var dueDate: Date? = nil
    
    init() {
        if  let savedTodos = UserDefaults.standard.data(forKey: "todos"){
            if let decoded = try? JSONDecoder().decode([ToDoItem].self, from: savedTodos){
                self.todos = decoded
                return
            }
        }
        self.todos = []
    }
    
    private func saveTodos(){
        if let encoded = try? JSONEncoder().encode(todos){
            UserDefaults.standard.set(encoded, forKey: "todos")
        }
    }
    
    func addTodo(todo:ToDoItem){
        todos.append(todo)
    }
    
    func updateTodo(todo: ToDoItem){
        if let index = todos.firstIndex(where: {$0.id == todo.id}){
            todos[index] = todo
        }
    }
    
    func deleteTodo(at offsets: IndexSet){
        todos.remove(atOffsets: offsets)
    }
    
    func toggleCompletion(todo: ToDoItem){
        if let index = todos.firstIndex(where: { $0.id == todo.id }){
            todos[index].isCompleted.toggle()
            
            if todos[index].isCompleted{
                todos[index].CompletedAt = Date()
            }else{
                todos[index].CompletedAt = nil
            }
        }
        
        
    }
        
}
