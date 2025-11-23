//
//  HomeView.swift
//  HabitTracker
//
//  Created on November 23, 2025.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var showingAddHabit = false
    
    var body: some View {
        NavigationStack {
            List(viewModel.habits) { habit in
                Text(habit.name)
                    .font(.body)
            }
            .navigationTitle("Habits")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingAddHabit = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddHabit) {
                AddHabitView { habitName in
                    viewModel.addHabit(name: habitName)
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
