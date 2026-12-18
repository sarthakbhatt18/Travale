import Foundation

struct Story: Identifiable, Hashable {
    var id: String { title }
    let title: String
    let place: String
    let category: String      // Nature, Heritage, Religious, Spirituality, Folklore, Wildlife
    let seconds: Int
    var transcript: [String] = [
        "Where the dusty plains abruptly meet the sky, the team pushed further into the hills.",
        "Hidden inside the belfry gears, a cog threatened time.",
        "Soft murmurs echoed down the quiet valley, and every step told another story."
    ]
    var durationText: String { String(format: "%d:%02d", seconds / 60, seconds % 60) }
}

struct Destination: Identifiable, Hashable {
    var id: String { name }
    let name: String
    let region: String
    let tagline: String
    let stories: [Story]
}

struct StoryRoute: Identifiable, Hashable {
    var id: String { title }
    let title: String
    let tagline: String
    let destination: String
    let km: Int
    let eta: String
    let stories: [Story]
}

struct Trip: Identifiable, Hashable {
    var id: String { title }
    let title: String      // "Mussoorie Trip"
    let code: String       // "DDN → MSR"
    let date: String
    let storyCount: Int
}

struct Place: Identifiable, Hashable {
    var id: String { name }
    let name: String
    let blurb: String
    let rating: Double
}
