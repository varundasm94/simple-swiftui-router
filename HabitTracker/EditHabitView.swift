//
//  EditHabitView.swift
//  HabitTracker
//
//  Created on November 23, 2025.
//

import SwiftUI

struct EditHabitView: View {
    @Environment(Router.self) private var router
    @State private var habitName: String
    
    let habit: Habit
    
    init(habit: Habit) {
        self.habit = habit
        _habitName = State(initialValue: habit.name)
    }
    
    var body: some View {
        Form {
            Section {
                TextField("Habit Name", text: $habitName)
            }
        }
        .navigationTitle("Edit Habit")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") {
                    saveHabit()
                }
                .disabled(habitName.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
    }
    
    private func saveHabit() {
        let trimmedName = habitName.trimmingCharacters(in: .whitespaces)
        guard !trimmedName.isEmpty else { return }
        
        // TODO: Update via API or Core Data
        print("💾 Updating habit \(habit.id): \(trimmedName)")
        
        router.popToRoot()
    }
}
