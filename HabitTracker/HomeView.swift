//
//  HomeView.swift
//  HabitTracker
//
//  Created on November 23, 2025.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        HomeViewContent()
            .router()
    }
}

private struct HomeViewContent: View {
    @Environment(Router.self) private var router
    @EnvironmentObject private var viewModel: HomeViewModel
    
    var body: some View {
        List(viewModel.habits) { habit in
            Button {
                router.navigateToEditHabit(habit)
            } label: {
                Text(habit.name)
                    .font(.body)
                    .foregroundColor(.primary)
            }
        }
        .navigationTitle("Habits")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    router.navigateToAddHabit()
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
    }
}

#Preview {
    HomeView()
}
