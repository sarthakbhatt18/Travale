import SwiftUI

struct PlaylistsView: View {
    enum Tab: String, CaseIterable { case downloads = "Downloads", bucketlist = "Bucketlist", history = "History" }
    @State private var tab: Tab = .downloads

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Picker("", selection: $tab) {
                        ForEach(Tab.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                    }
                    .pickerStyle(.segmented)

                    switch tab {
                    case .downloads: downloads
                    case .bucketlist: bucketlist
                    case .history: history
                    }
                }
                .padding()
            }
            .background(Color.brandCream.ignoresSafeArea())
            .navigationTitle("Playlist")
            .appDestinations()
        }
    }

    private var downloads: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionTitle("Routes", subtitle: "3 downloaded")
            ForEach(SampleData.routes.prefix(3)) { routeCard($0, tag: "Available offline") }
            sectionTitle("Locations", subtitle: "3 downloaded")
            ForEach(SampleData.destinations.prefix(3)) { destinationRow($0) }
            sectionTitle("Stories", subtitle: "4 downloaded")
            ForEach(SampleData.allStories.prefix(4)) { StoryRow(story: $0, queue: SampleData.allStories) }
        }
    }

    private var bucketlist: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionTitle("Bucketlist Locations", subtitle: "3 saved")
            ForEach(SampleData.destinations.prefix(3)) { destinationRow($0) }
            sectionTitle("Bucketlist Routes", subtitle: "2 saved")
            ForEach(SampleData.routes.prefix(2)) { routeCard($0, tag: "Saved") }
        }
    }

    private var history: some View {
        VStack(alignment: .leading, spacing: 14) {
            sectionTitle("Recently Heard Stories", subtitle: "View all")
            ForEach(SampleData.allStories.prefix(5)) { StoryRow(story: $0, queue: SampleData.allStories) }
            sectionTitle("Previous Trips", subtitle: "View all")
            ForEach(SampleData.trips) { trip in
                HStack {
                    VStack(alignment: .leading, spacing: 3) {
                        Text(trip.title).font(.headline)
                        Text(trip.code).font(.caption).foregroundStyle(.secondary)
                    }
                    Spacer()
                    Text("\(trip.date) · \(trip.storyCount) Stories").font(.caption)
                }
                .padding().background(Color.white, in: RoundedRectangle(cornerRadius: 14))
            }
        }
    }

    private func sectionTitle(_ t: String, subtitle: String) -> some View {
        HStack { Text(t).font(.title3.bold()); Spacer(); Text(subtitle).font(.caption).foregroundStyle(.secondary) }
    }

    private func routeCard(_ r: StoryRoute, tag: String) -> some View {
        NavigationLink(value: r) {
            HStack {
                VStack(alignment: .leading, spacing: 3) {
                    Text(r.title).font(.headline)
                    Text("\(r.km) km total · \(r.stories.count) stories · \(tag)").font(.caption).foregroundStyle(.secondary)
                }
                Spacer()
                Image(systemName: "chevron.right").foregroundStyle(.secondary)
            }
            .padding().background(Color.white, in: RoundedRectangle(cornerRadius: 14))
        }
        .buttonStyle(.plain)
    }

    private func destinationRow(_ d: Destination) -> some View {
        NavigationLink(value: d) {
            HStack {
                Image(systemName: "mappin.circle.fill").foregroundStyle(Color.brandGreen)
                Text(d.name).font(.headline)
                Spacer()
                Text("\(d.stories.count) stories").font(.caption).foregroundStyle(.secondary)
            }
            .padding().background(Color.white, in: RoundedRectangle(cornerRadius: 14))
        }
        .buttonStyle(.plain)
    }
}
