//
//  Extensions.swift
//  ToDoApp
//
//  Created by Macbook Pro on 08/12/2025.
//

import Foundation

enum Priority: String,Identifiable, Codable, CaseIterable{
    case low = "Low"
    case medium = "Medium"
    case high = "High"
    
    var id: String { self.rawValue}
}


