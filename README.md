# Simple SwiftUI Router

A lightweight navigation router for SwiftUI using `@Observable`, `NavigationStack`, and `NavigationPath`.

## Features

- Type-safe routing with custom `Route` enum
- Modern `@Observable` framework (iOS 17+)
- Decoupled architecture - views don't share state
- Single `.router()` modifier for easy integration

## Usage

### 1. Define Routes

```swift
enum Route: Hashable {
    case addHabit
    case editHabit(Habit)
}
```

### 2. Create Router

```swift
@Observable
class Router {
    var path = NavigationPath()
    
    func navigateToAddHabit() {
        path.append(Route.addHabit)
    }
    
    func popToRoot() {
        path.removeLast(path.count)
    }
}
```

### 3. Apply to View

```swift
struct HomeView: View {
    var body: some View {
        HomeViewContent()
            .router()
    }
}
```

### 4. Navigate

```swift
struct HomeViewContent: View {
    @Environment(Router.self) private var router
    
    var body: some View {
        Button("Add Habit") {
            router.navigateToAddHabit()
        }
    }
}
```

