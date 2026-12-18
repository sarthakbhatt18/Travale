import SwiftUI

struct JourneyView: View {
    @Environment(AppState.self) private var app
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        if let route = app.activeRoute {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    HStack {
                        Button { dismiss() } label: { Image(systemName: "chevron.down") }
                        Spacer()
                        Text("To \(route.destination)").font(.headline)
                        Spacer()
                        Image(systemName: "chevron.down").opacity(0)
                    }

                    if let story = app.currentStory {
                        HStack(spacing: 12) {
                            StoryArtwork(category: story.category, size: 64)
                            VStack(alignment: .leading) {
                                Text("Now Playing").font(.caption).foregroundStyle(.secondary)
                                Text(story.title).font(.headline)
                            }
                            Spacer()
                            Button { app.togglePlay() } label: {
                                Image(systemName: app.isPlaying ? "pause.fill" : "play.fill").font(.title3)
                            }
                        }
                        .padding().background(Color.white, in: RoundedRectangle(cornerRadius: 16))
                        .onTapGesture { dismiss(); app.showNowPlaying = true }
                    }

                    if let next = app.upcoming {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Upcoming Story").font(.caption).foregroundStyle(.secondary)
                            Text(next.title).font(.headline)
                            Text("Next story in 1.2 KM").font(.caption).foregroundStyle(Color.brandAccent)
                        }
                    }

                    HStack {
                        stat("Estimated Time", route.eta)
                        stat("Total Distance", "\(route.km)km")
                        stat("Stories on Route", "\(route.stories.count) Stories")
                    }

                    Text("Stories").font(.title3.bold())
                    ForEach(route.stories) { StoryRow(story: $0, queue: route.stories) }

                    Button(role: .destructive) { app.endJourney() } label: {
                        Text("End Journey").frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent).tint(.red).controlSize(.large)
                }
                .padding()
            }
            .background(Color.brandCream.ignoresSafeArea())
        }
    }

    private func stat(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title).font(.caption2).foregroundStyle(.secondary)
            Text(value).font(.subheadline.weight(.semibold))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(10).background(Color.white, in: RoundedRectangle(cornerRadius: 12))
    }
}
