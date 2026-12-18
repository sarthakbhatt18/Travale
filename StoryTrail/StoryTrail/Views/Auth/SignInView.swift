import SwiftUI

struct SignInView: View {
    @Environment(AppState.self) private var app

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.brandGreen, Color.brandInk], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack(spacing: 16) {
                Spacer()
                Image(systemName: "mountain.2.fill").font(.system(size: 64)).foregroundStyle(.white)
                Text("Every place has a story.\nHear it.")
                    .font(.largeTitle.bold()).multilineTextAlignment(.center).foregroundStyle(.white)
                Text("Hills, heritage & hidden stories")
                    .foregroundStyle(.white.opacity(0.8))
                Spacer()

                authButton("Sign in with Apple", system: "apple.logo", filled: true) { app.isSignedIn = true }
                authButton("Continue with Phone", system: "phone.fill", filled: false) { app.isSignedIn = true }
                Button("Continue as Guest") { app.isGuest = true; app.isSignedIn = true }
                    .foregroundStyle(.white).padding(.top, 4)
            }
            .padding(24)
        }
    }

    private func authButton(_ title: String, system: String, filled: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(title, systemImage: system)
                .font(.headline).frame(maxWidth: .infinity).padding()
                .background(filled ? Color.white : Color.white.opacity(0.15), in: RoundedRectangle(cornerRadius: 14))
                .foregroundStyle(filled ? Color.brandInk : Color.white)
        }
    }
}
