import Foundation

enum SampleData {
    static let categories = ["Nature", "Heritage", "Religious", "Spirituality"]

    // Mussoorie
    static let lostTrail   = Story(title: "The Lost Trail of Landour", place: "Mussoorie", category: "Heritage", seconds: 115)
    static let kempty      = Story(title: "Whispers of Kempty Falls", place: "Mussoorie", category: "Nature", seconds: 115)
    static let mindrolling = Story(title: "Mindrolling Monastery", place: "Dehradun", category: "Religious", seconds: 115)
    static let camelBack   = Story(title: "The Camel Back Road", place: "Mussoorie", category: "Nature", seconds: 115)
    static let clockTower  = Story(title: "The Clock Tower Chronicles", place: "Mussoorie", category: "Heritage", seconds: 115)
    static let pines       = Story(title: "The Whispering Pines", place: "Landour", category: "Nature", seconds: 190)
    // Lansdowne / Kumaon
    static let enigma      = Story(title: "The Lansdowne Enigma", place: "Lansdowne", category: "Heritage", seconds: 115)
    static let mukteshwar  = Story(title: "Echoes of Mukteshwar", place: "Mukteshwar", category: "Religious", seconds: 115)
    static let chakrata    = Story(title: "The Chakrata Chapter", place: "Chakrata", category: "Heritage", seconds: 115)
    static let gateway     = Story(title: "The Gateway of Kumaon", place: "Haldwani", category: "Folklore", seconds: 190)
    static let fourComp    = Story(title: "The Tale of the Four Companions", place: "Nainital", category: "Folklore", seconds: 130)
    static let bholenath   = Story(title: "The Sacrifice and Wrath of Bholenath", place: "Manaskhand", category: "Religious", seconds: 190)
    static let patal       = Story(title: "The Story of Patal Bhuvaneshwar", place: "Manaskhand", category: "Spirituality", seconds: 190)
    static let deodar      = Story(title: "Whispers of the Deodars", place: "Manaskhand", category: "Nature", seconds: 190)
    // Ranikhet
    static let british     = Story(title: "The British Retreat", place: "Ranikhet", category: "Heritage", seconds: 115)
    static let orchard     = Story(title: "The Orchard of Clouds", place: "Ranikhet", category: "Nature", seconds: 115)
    static let wishes      = Story(title: "A Thousand Wishes", place: "Ranikhet", category: "Spirituality", seconds: 115)
    // Bhimtal
    static let witness     = Story(title: "The Silent Witness", place: "Bhimtal", category: "Heritage", seconds: 115)
    static let bhima       = Story(title: "The Legend of Bhima", place: "Bhimtal", category: "Folklore", seconds: 115)
    static let island      = Story(title: "The Island of Secrets", place: "Bhimtal", category: "Nature", seconds: 115)

    static let allStories: [Story] = [
        lostTrail, kempty, mindrolling, camelBack, clockTower, pines, enigma, mukteshwar, chakrata,
        gateway, fourComp, bholenath, patal, deodar, british, orchard, wishes, witness, bhima, island
    ]

    static let destinations: [Destination] = [
        Destination(name: "Mussoorie", region: "Uttarakhand", tagline: "Hills, heritage & hidden stories",
                    stories: [lostTrail, kempty, mindrolling, camelBack, clockTower]),
        Destination(name: "Lansdowne", region: "Uttarakhand", tagline: "Where Mountains meet the Sky",
                    stories: [enigma, pines]),
        Destination(name: "Mukteshwar", region: "Uttarakhand", tagline: "Echoes above the orchards",
                    stories: [mukteshwar, orchard]),
        Destination(name: "Chakrata", region: "Uttarakhand", tagline: "Forests of the Jaunsar",
                    stories: [chakrata]),
    ]

    static let routes: [StoryRoute] = [
        StoryRoute(title: "Manaskhand", tagline: "The Gateway of Kumaon", destination: "Manaskhand",
                   km: 128, eta: "19h 50m", stories: [gateway, fourComp, bholenath, patal, deodar, mukteshwar]),
        StoryRoute(title: "Landour", tagline: "Hills, heritage & hidden stories", destination: "Mussoorie",
                   km: 44, eta: "1h 10m", stories: [lostTrail, pines, kempty, clockTower]),
        StoryRoute(title: "Ranikhet", tagline: "Stories of the brave", destination: "Ranikhet",
                   km: 42, eta: "2h 05m", stories: [british, orchard, wishes, enigma, pines, deodar]),
        StoryRoute(title: "Bhimtal", tagline: "Lakeside escapes in Kumaon", destination: "Bhimtal",
                   km: 23, eta: "55m", stories: [witness, bhima, island, fourComp, gateway]),
    ]

    static let trips: [Trip] = [
        Trip(title: "Haridwar Trip", code: "DDN → HRD", date: "Nov 2, 2026", storyCount: 6),
        Trip(title: "Haldwani Trip", code: "DDN → HLD", date: "Oct 25, 2026", storyCount: 6),
        Trip(title: "Mussoorie Trip", code: "DDN → MSR", date: "Oct 15, 2026", storyCount: 5),
    ]

    static let naturePlaces: [Place] = [
        Place(name: "Shikhar Falls", blurb: "Adventurous waterfall trek.", rating: 4.5),
        Place(name: "Lambi Dehar Mines", blurb: "Abandoned mines.", rating: 4.6),
        Place(name: "Dwara Sunset Point", blurb: "Sunset view point.", rating: 4.2),
    ]
}
