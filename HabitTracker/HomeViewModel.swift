//
//  HomeViewModel.swift
//  HabitTracker
//
//  Created on November 23, 2025.
//

import Foundation
import Combine

@MainActor
class HomeViewModel: ObservableObject {
    @Published var habits: [Habit] = []
    
    init() {
        // Initialize with some sample habits
        habits = [
            Habit(name: "Morning Exercise"),
            Habit(name: "Read for 30 minutes"),
            Habit(name: "Drink 8 glasses of water")
        ]
    }
    
    func addHabit(name: String) {
        let newHabit = Habit(name: name)
        habits.append(newHabit)
    }
    
    func updateHabit(_ habit: Habit, newName: String) {
        if let index = habits.firstIndex(where: { $0.id == habit.id }) {
            habits[index].name = newName
        }
    }
}
