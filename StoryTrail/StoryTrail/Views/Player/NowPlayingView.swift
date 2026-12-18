import SwiftUI

struct NowPlayingView: View {
    @Environment(AppState.self) private var app
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        if let story = app.currentStory {
            let progress = Binding<Double>(get: { app.elapsed }, set: { app.elapsed = $0 })
            ScrollView {
                VStack(spacing: 18) {
                    HStack {
                        Button { dismiss() } label: { Image(systemName: "chevron.down") }
                        Spacer()
                        Text("NOW PLAYING").font(.caption.weight(.semibold)).tracking(1.5)
                        Spacer()
                        Image(systemName: "chevron.down").opacity(0)
                    }

                    StoryArtwork(category: story.category, size: 280)

                    HStack {
                        VStack(alignment: .leading, spacing: 6) {
                            Text(story.title).font(.title2.bold())
                            CategoryChip(title: story.category)
                        }
                        Spacer()
                        Button { app.toggleLike(story) } label: {
                            Image(systemName: app.isLiked(story) ? "heart.fill" : "heart").font(.title2)
                        }
                    }

                    VStack(spacing: 4) {
                        Slider(value: progress, in: 0...Double(story.seconds))
                        HStack {
                            Text(mmss(app.elapsed)); Spacer(); Text(mmss(Double(story.seconds)))
                        }
                        .font(.caption).foregroundStyle(.secondary)
                    }

                    HStack(spacing: 40) {
                        Button { app.previous() } label: { Image(systemName: "backward.fill").font(.title) }
                        Button { app.togglePlay() } label: {
                            Image(systemName: app.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                                .font(.system(size: 64))
                        }
                        Button { app.next() } label: { Image(systemName: "forward.fill").font(.title) }
                    }
                    .foregroundStyle(Color.brandGreen)

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Transcription").font(.headline)
                        ForEach(story.transcript, id: \.self) { Text($0).foregroundStyle(.secondary) }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding().background(Color.white, in: RoundedRectangle(cornerRadius: 16))
                }
                .padding()
            }
            .background(Color.brandCream.ignoresSafeArea())
        }
    }
}
