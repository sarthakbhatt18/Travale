import SwiftUI

@main
struct MyApp: App {
    @State private var app = AppState()

    var body: some Scene {
        WindowGroup {
            Group {
                if app.isSignedIn { MainTabView() } else { SignInView() }
            }
            .environment(app)
            .tint(Color.brandGreen)
        }
    }
}
