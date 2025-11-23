//
//  RouterViewModifier.swift
//  HabitTracker
//
//  Created on November 23, 2025.
//

import SwiftUI

struct RouterViewModifier: ViewModifier {
    @State private var router = Router()
    
    func body(content: Content) -> some View {
        NavigationStack(path: $router.path) {
            content
                .navigationDestination(for: Route.self) { route in
                    routeView(for: route)
                }
        }
        .environment(router)
    }
    
    @ViewBuilder
    private func routeView(for route: Route) -> some View {
        switch route {
        case .home:
            HomeView()
            
        case .addHabit:
            AddHabitView()
            
        case .editHabit(let habit):
            EditHabitView(habit: habit)
            
        case .settings:
            SettingsView()
            
        case .calendar:
            CalendarView()
        }
    }
}

extension View {
    func router() -> some View {
        self.modifier(RouterViewModifier())
    }
}
