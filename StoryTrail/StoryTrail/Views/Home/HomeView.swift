import SwiftUI

struct HomeView: View {
    @Environment(AppState.self) private var app
    @State private var selectedCategory: String?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    header
                    NavigationLink { SearchView() } label: { searchBar }.buttonStyle(.plain)
                    if let route = app.activeRoute { journeyCard(route) }
                    categories
                    nearbyStories
                    featuredRoutes
                    suggestedDestinations
                }
                .padding()
            }
            .background(Color.brandCream.ignoresSafeArea())
            .navigationBarHidden(true)
            .appDestinations()
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Current location").font(.caption).foregroundStyle(.secondary)
                Label("Mussoorie, Uttarakhand", systemImage: "location.fill").font(.headline)
            }
            Spacer()
            Button("Change") {}.font(.subheadline)
        }
    }

    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass")
            Text("Where to?").foregroundStyle(.secondary)
            Spacer()
        }
        .padding(14)
        .background(Color.white, in: RoundedRectangle(cornerRadius: 14))
    }

    private func journeyCard(_ route: StoryRoute) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Ongoing Journey").font(.caption).foregroundStyle(.white.opacity(0.8))
                Text("To \(route.destination)").font(.headline).foregroundStyle(.white)
            }
            Spacer()
            Button("Resume") { app.showJourney = true }
                .buttonStyle(.borderedProminent).tint(Color.brandAccent)
        }
        .padding()
        .background(Color.brandGreen, in: RoundedRectangle(cornerRadius: 16))
    }

    private var categories: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(SampleData.categories, id: \.self) { c in
                    CategoryChip(title: c, selected: selectedCategory == c)
                        .onTapGesture { selectedCategory = (selectedCategory == c ? nil : c) }
                }
            }
        }
    }

    private var nearbyStories: some View {
        let stories = SampleData.allStories.filter { selectedCategory == nil || $0.category == selectedCategory }
        return VStack(alignment: .leading, spacing: 12) {
            Text("Nearby Stories").font(.title3.bold())
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 14) {
                    ForEach(stories.prefix(8)) { story in
                        Button { app.play(story, queue: stories) } label: {
                            VStack(alignment: .leading, spacing: 8) {
                                StoryArtwork(category: story.category, size: 140)
                                Text(story.title).font(.subheadline.weight(.semibold)).lineLimit(2)
                                Text("\(story.durationText) · \(story.place)").font(.caption).foregroundStyle(.secondary)
                            }
                            .frame(width: 140, alignment: .leading)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
        }
    }

    private var featuredRoutes: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Featured routes").font(.title3.bold())
            ForEach(SampleData.routes) { route in
                NavigationLink(value: route) {
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(route.title).font(.headline)
                            Text(route.tagline).font(.subheadline).foregroundStyle(.secondary)
                            Text("\(route.km) km total | \(route.stories.count) Stories").font(.caption)
                        }
                        Spacer()
                        Text("View route >").font(.caption.weight(.semibold)).foregroundStyle(Color.brandGreen)
                    }
                    .padding()
                    .background(Color.white, in: RoundedRectangle(cornerRadius: 16))
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var suggestedDestinations: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Suggested destinations").font(.title3.bold())
            ForEach(SampleData.destinations) { d in
                NavigationLink(value: d) {
                    HStack {
                        Image(systemName: "mappin.circle.fill").foregroundStyle(Color.brandGreen)
                        VStack(alignment: .leading) {
                            Text(d.name).font(.headline)
                            Text(d.tagline).font(.caption).foregroundStyle(.secondary)
                        }
                        Spacer()
                        Image(systemName: "chevron.right").foregroundStyle(.secondary)
                    }
                    .padding()
                    .background(Color.white, in: RoundedRectangle(cornerRadius: 14))
                }
                .buttonStyle(.plain)
            }
        }
    }
}
