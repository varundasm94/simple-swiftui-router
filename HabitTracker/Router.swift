//
//  Router.swift
//  HabitTracker
//
//  Created on November 23, 2025.
//

import SwiftUI
import Observation

enum Route: Hashable {
    case home
    case addHabit
    case editHabit(Habit)
    case settings
    case calendar
}

@Observable
class Router {
    var path = NavigationPath()
    
    func navigateToHome() {
        path.append(Route.home)
    }
    
    func navigateToAddHabit() {
        path.append(Route.addHabit)
    }
    
    func navigateToEditHabit(_ habit: Habit) {
        path.append(Route.editHabit(habit))
    }
    
    func navigateToSettings() {
        path.append(Route.settings)
    }
    
    func navigateToCalendar() {
        path.append(Route.calendar)
    }
    
    func pop() {
        if !path.isEmpty {
            path.removeLast()
        }
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
}
