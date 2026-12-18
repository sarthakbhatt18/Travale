import SwiftUI

struct RouteDetailView: View {
    @Environment(AppState.self) private var app
    let route: StoryRoute

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Text(route.title).font(.largeTitle.bold())
                Text(route.tagline).foregroundStyle(.secondary)
                Text("\(route.km) km total | \(route.stories.count) Stories · \(route.eta)").font(.subheadline)

                Button { app.startJourney(route) } label: {
                    Label("Start Journey", systemImage: "location.north.fill").frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent).controlSize(.large)

                Text("Stories on route").font(.title3.bold()).padding(.top, 8)
                ForEach(Array(route.stories.enumerated()), id: \.element.id) { index, story in
                    HStack(alignment: .center) {
                        Text("\(index + 1)").font(.headline).frame(width: 24).foregroundStyle(Color.brandAccent)
                        StoryRow(story: story, queue: route.stories)
                    }
                }
            }
            .padding()
        }
        .background(Color.brandCream.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
    }
}
