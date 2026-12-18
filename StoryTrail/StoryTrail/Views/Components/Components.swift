import SwiftUI

struct StoryArtwork: View {
    let category: String
    var size: CGFloat = 56

    var body: some View {
        RoundedRectangle(cornerRadius: size * 0.2)
            .fill(LinearGradient(colors: [Color.brandGreen, Color.brandGreen.opacity(0.5)],
                                 startPoint: .topLeading, endPoint: .bottomTrailing))
            .frame(width: size, height: size)
            .overlay(Image(systemName: icon).font(.system(size: size * 0.4)).foregroundStyle(.white))
    }

    private var icon: String {
        switch category {
        case "Nature": return "leaf.fill"
        case "Heritage": return "building.columns.fill"
        case "Religious", "Spirituality": return "sparkles"
        case "Wildlife": return "pawprint.fill"
        default: return "book.fill"
        }
    }
}

struct CategoryChip: View {
    let title: String
    var selected = false
    var body: some View {
        Text(title)
            .font(.subheadline.weight(.medium))
            .padding(.horizontal, 14).padding(.vertical, 8)
            .background(selected ? Color.brandGreen : Color.white, in: Capsule())
            .foregroundStyle(selected ? Color.white : Color.brandInk)
            .overlay(Capsule().stroke(Color.brandGreen.opacity(0.25)))
    }
}

struct StoryRow: View {
    @Environment(AppState.self) private var app
    let story: Story
    var queue: [Story]

    var body: some View {
        HStack(spacing: 12) {
            StoryArtwork(category: story.category)
            VStack(alignment: .leading, spacing: 3) {
                Text(story.title).font(.headline).foregroundStyle(Color.brandInk).lineLimit(2)
                Text("\(story.durationText)  ·  \(story.place)").font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            Button { app.toggleLike(story) } label: {
                Image(systemName: app.isLiked(story) ? "heart.fill" : "heart")
            }
            Button { app.play(story, queue: queue) } label: {
                Image(systemName: "play.circle.fill").font(.title2)
            }
        }
        .buttonStyle(.plain)
        .foregroundStyle(Color.brandGreen)
    }
}

struct MiniPlayer: View {
    @Environment(AppState.self) private var app

    var body: some View {
        if let story = app.currentStory {
            HStack(spacing: 12) {
                StoryArtwork(category: story.category, size: 40)
                VStack(alignment: .leading) {
                    Text("Now Playing").font(.caption2).foregroundStyle(.secondary)
                    Text(story.title).font(.subheadline.weight(.semibold)).lineLimit(1)
                }
                Spacer()
                Button { app.togglePlay() } label: {
                    Image(systemName: app.isPlaying ? "pause.fill" : "play.fill").font(.title3)
                }
            }
            .padding(10)
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 16))
            .padding(.horizontal)
            .padding(.bottom, 4)
            .contentShape(Rectangle())
            .onTapGesture { app.showNowPlaying = true }
        }
    }
}

extension View {
    /// Register navigation for routes & destinations inside any NavigationStack.
    func appDestinations() -> some View {
        self
            .navigationDestination(for: StoryRoute.self) { RouteDetailView(route: $0) }
            .navigationDestination(for: Destination.self) { DestinationView(destination: $0) }
    }
}
