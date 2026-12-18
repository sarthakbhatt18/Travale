import SwiftUI

struct MainTabView: View {
    @Environment(AppState.self) private var app

    var body: some View {
        @Bindable var app = app
        TabView {
            HomeView()
                .tabItem { Label("Home", systemImage: "house.fill") }
            PlaylistsView()
                .tabItem { Label("Playlists", systemImage: "music.note.list") }
            ProfileView()
                .tabItem { Label("Profile", systemImage: "person.fill") }
        }
        .fullScreenCover(isPresented: $app.showNowPlaying) { NowPlayingView() }
        .fullScreenCover(isPresented: $app.showJourney) { JourneyView() }
        .overlay(alignment: .bottom) {
            MiniPlayer().padding(.bottom, 56)
        }
    }
}
