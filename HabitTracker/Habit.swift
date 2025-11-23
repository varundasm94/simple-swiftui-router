//
//  Habit.swift
//  HabitTracker
//
//  Created on November 23, 2025.
//

import Foundation

struct Habit: Identifiable, Hashable {
    let id: UUID
    var name: String
    
    init(id: UUID = UUID(), name: String) {
        self.id = id
        self.name = name
    }
}
