import SwiftUI

@main
struct PiliSwiftApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
                .tint(Theme.accent)
        }
    }
}

enum Theme {
    static let accent = Color(red: 0.984, green: 0.447, blue: 0.600) // #FB7299
}
