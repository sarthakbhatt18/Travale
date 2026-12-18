import SwiftUI

struct DestinationView: View {
    @Environment(AppState.self) private var app
    let destination: Destination

    private var mapsURL: URL {
        let q = (destination.name + " Uttarakhand").addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        return URL(string: "http://maps.apple.com/?q=\(q)")!
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(destination.name).font(.largeTitle.bold())
                Text("\(destination.tagline) · \(destination.region)").foregroundStyle(.secondary)

                HStack {
                    Button {
                        if let first = destination.stories.first { app.play(first, queue: destination.stories) }
                    } label: { Label("Play All", systemImage: "play.fill").frame(maxWidth: .infinity) }
                        .buttonStyle(.borderedProminent)
                    Link(destination: mapsURL) {
                        Label("Directions", systemImage: "arrow.triangle.turn.up.right.diamond.fill")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                }

                Text("Stories in \(destination.name)").font(.title3.bold()).padding(.top, 8)
                ForEach(destination.stories) { s in
                    StoryRow(story: s, queue: destination.stories)
                }
            }
            .padding()
        }
        .background(Color.brandCream.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
    }
}
