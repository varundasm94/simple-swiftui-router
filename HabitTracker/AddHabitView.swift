//
//  AddHabitView.swift
//  HabitTracker
//
//  Created on November 23, 2025.
//

import SwiftUI

struct AddHabitView: View {
    @Environment(Router.self) private var router
    @State private var habitName = ""
    
    var body: some View {
        Form {
            Section {
                TextField("Habit Name", text: $habitName)
            }
        }
        .navigationTitle("New Habit")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button("Cancel") {
                    router.pop()
                }
            }
            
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
        
        // TODO: Save to API or Core Data
        print("💾 Saving habit to API: \(trimmedName)")
        
        router.popToRoot()
    }
}
