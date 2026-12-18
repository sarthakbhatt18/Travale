import SwiftUI

struct LikedStoriesView: View {
    enum SortOption: String, CaseIterable {
        case recent = "Most recently heard", oldest = "Oldest heard", location = "Location"
        case az = "Title: A–Z", za = "Title: Z–A"
    }
    @Environment(AppState.self) private var app
    @State private var sort: SortOption = .recent
    @State private var selecting = false
    @State private var selection = Set<String>()

    private var stories: [Story] {
        let liked = SampleData.allStories.filter { app.likedIDs.contains($0.id) }
        switch sort {
        case .recent: return liked
        case .oldest: return liked.reversed()
        case .location: return liked.sorted { $0.place < $1.place }
        case .az: return liked.sorted { $0.title < $1.title }
        case .za: return liked.sorted { $0.title > $1.title }
        }
    }

    var body: some View {
        List {
            if stories.isEmpty {
                Text("No list Available currently").foregroundStyle(.secondary)
            }
            ForEach(stories) { story in
                HStack {
                    if selecting {
                        Image(systemName: selection.contains(story.id) ? "checkmark.circle.fill" : "circle")
                            .foregroundStyle(Color.brandGreen)
                    }
                    StoryRow(story: story, queue: stories)
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    guard selecting else { return }
                    if selection.contains(story.id) { selection.remove(story.id) } else { selection.insert(story.id) }
                }
            }
        }
        .navigationTitle("Liked Stories")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu("Sort") {
                    Picker("Sort", selection: $sort) {
                        ForEach(SortOption.allCases, id: \.self) { Text($0.rawValue).tag($0) }
                    }
                }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button(selecting ? "Cancel" : "Select") { selecting.toggle(); selection.removeAll() }
            }
        }
        .safeAreaInset(edge: .bottom) {
            if selecting {
                HStack {
                    Text("\(selection.count) stories selected").font(.subheadline)
                    Spacer()
                    Button("Select all") { selection = Set(stories.map(\.id)) }
                    ShareLink(item: stories.filter { selection.contains($0.id) }.map(\.title).joined(separator: ", ")) {
                        Text("Share as a list")
                    }
                    .disabled(selection.isEmpty)
                }
                .padding().background(.regularMaterial)
            }
        }
    }
}
