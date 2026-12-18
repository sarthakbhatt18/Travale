import SwiftUI

struct SearchView: View {
    @State private var query = ""
    @State private var recents = ["Landour", "Clock Tower", "Kempty"]

    private var destinationResults: [Destination] {
        SampleData.destinations.filter { $0.name.localizedCaseInsensitiveContains(query) }
    }
    private var storyResults: [Story] {
        SampleData.allStories.filter {
            $0.title.localizedCaseInsensitiveContains(query) || $0.place.localizedCaseInsensitiveContains(query)
        }
    }

    var body: some View {
        List {
            if query.isEmpty {
                if !recents.isEmpty {
                    Section {
                        ForEach(recents, id: \.self) { r in
                            Button { query = r } label: { Label(r, systemImage: "clock.arrow.circlepath") }
                        }
                    } header: {
                        HStack {
                            Text("Recent searches")
                            Spacer()
                            Button("Clear") { recents.removeAll() }
                        }
                    }
                }
            } else {
                if !destinationResults.isEmpty {
                    Section("Destinations") {
                        ForEach(destinationResults) { d in
                            NavigationLink(value: d) { Label(d.name, systemImage: "mappin.circle") }
                        }
                    }
                }
                Section("Stories") {
                    ForEach(storyResults) { s in StoryRow(story: s, queue: storyResults) }
                }
            }
        }
        .navigationTitle("Search")
        .navigationBarTitleDisplayMode(.inline)
        .searchable(text: $query, prompt: "Search destination")
        .onSubmit(of: .search) {
            if !query.isEmpty && !recents.contains(query) { recents.insert(query, at: 0) }
        }
    }
}
