//
//  TodoListView.swift
//  ToDoApp
//
//  Created by Macbook Pro on 08/12/2025.
//

import SwiftUI

struct TodoListView: View {
    
    @StateObject private var vm = ToDoViewModel()
    @State private var isShowingAddEditTodoView = false
    
    var body: some View {
        NavigationView {
            List {
                ForEach(vm.todos) { todo in
                    HStack{
                        Button {
                            vm.toggleCompletion(todo: todo)
                        } label: {
                            Image(systemName: todo.isCompleted ? "checkmark.circle.fill":"circle")
                                .foregroundStyle(todo.isCompleted ? .green : .gray)
                        }
                        .buttonStyle(.plain)
                        
                        VStack(alignment: .leading) {
                            Text(todo.title)
                                .font(.system(size: 22))
                                .strikethrough(todo.isCompleted)
                                .foregroundStyle(todo.isCompleted ? .gray : .primary)
                            
                            HStack {
                                Text("Priority: ")
                                    .font(.subheadline)
                                
                                Text(todo.priority.rawValue)
                                    .font(.subheadline)
                                    .foregroundColor(priorityColor(priority: todo.priority))
                            }
                            
                            if let completedDate = todo.CompletedAt {
                                Text("Completed: \(completedDate.formatted(date: .abbreviated, time: .shortened))")
                                    .font(.caption2)
                                    .foregroundColor(.green)
                            }else{
                                if let due = todo.dueDate {
                                    Text("Due: \(due.formatted(date: .abbreviated, time: .omitted))")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                            }
                            
                            
                        }
                        
                        Spacer()
                        
                        NavigationLink(destination: AddEditTodoView(vm: vm, todo: todo)) {
                            EmptyView()
                        }.opacity(0)
                        
                    }
                }
                .onDelete(perform: vm.deleteTodo)
            }
            .navigationBarBackButtonHidden()
            .navigationTitle("Todo List")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isShowingAddEditTodoView = true
                    } label: {
                        Image(systemName: "plus.circle.fill")
                    }
                    
                }
            }
        }
        .sheet(isPresented:$isShowingAddEditTodoView) {
            AddEditTodoView(vm: vm, todo: nil)
        }
    }
    
}

#Preview {
    TodoListView()
}

extension TodoListView{
    func priorityColor(priority: Priority)-> Color{
        switch priority{
        case .low: return .blue
        case .medium: return .orange
        case .high: return .red
        }
    }
}
