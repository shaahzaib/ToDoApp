//
//  Add&EditView.swift
//  ToDoApp
//
//  Created by Macbook Pro on 08/12/2025.
//

import SwiftUI

struct AddEditTodoView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var vm: ToDoViewModel
    @State private var title: String
    @State private var description: String
    @State private var priority: Priority
    @State private var isDueDateEnabled : Bool
    var todoToEdit : ToDoItem?
    
    init(vm: ToDoViewModel,todo: ToDoItem?) {
        self.vm = vm
        self.todoToEdit = todo
        _title = State(initialValue: todo?.title ?? "")
        _description = State(initialValue: todo?.description ?? "")
        _priority = State(initialValue: todo?.priority ?? .medium)
        _isDueDateEnabled = State(initialValue: todo?.dueDate != nil)
    }
    
    var body: some View {
        NavigationView {
            Form {
                
                TextField("Title", text: $title)
                TextField("Description", text: $description)
                    .foregroundStyle(.gray)
                
                SetPriority
                
                DueDateToggle
                
                if vm.dueDate != nil{
                    SetDueDate
                }
                
            }
            .navigationTitle(todoToEdit == nil ? "Add Todo" : "Edit Todo")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveTodo()
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
        .navigationBarBackButtonHidden()
    }
}

#Preview {
    AddEditTodoView(vm: ToDoViewModel(), todo: nil)
}


extension AddEditTodoView{
    
    private var SetPriority: some View{
        //Set Priority
        Picker("Priority", selection: $priority) {
            ForEach(Priority.allCases) { p in
                Text(p.rawValue).tag(p)
            }
        }
    }
    
    private var DueDateToggle: some View{
        Toggle("Add Due Date", isOn: Binding(
            get: {
               vm.dueDate != nil
            }, set: { newDate in
                if newDate{
                    vm.dueDate = Date()
                }else{
                    vm.dueDate = nil
                }
            }
        ))
    }
    
    private var SetDueDate: some View{
        DatePicker("Due Date", selection: Binding(
            get: {vm.dueDate ?? Date() },
            set: {
                vm.dueDate = $0}), displayedComponents: .date)
    }
    
    private func saveTodo(){
        if let todoToEdit = todoToEdit{
            var updatedtodo = todoToEdit
            updatedtodo.title = title
            updatedtodo.description = description
            updatedtodo.dueDate = vm.dueDate
            updatedtodo.priority = priority
            vm.updateTodo(todo: updatedtodo)
        }else{
            let newtodo = ToDoItem(title: title, description: description,dueDate: vm.dueDate)
            vm.addTodo(todo: newtodo)
        }
    }
}
