import SwiftUI
import Observation

@Observable
final class AppState {
    // Auth
    var isSignedIn = false
    var isGuest = false

    // Player
    var currentStory: Story?
    var queue: [Story] = []
    var isPlaying = false
    var elapsed: Double = 0
    var showNowPlaying = false

    // Journey
    var activeRoute: StoryRoute?
    var showJourney = false

    // Library
    var likedIDs: Set<String> = ["The Lansdowne Enigma", "Echoes of Mukteshwar", "The Chakrata Chapter"]
    var bucketlistIDs: Set<String> = []

    private var timer: Timer?

    init() {
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            guard let self, self.isPlaying, let s = self.currentStory else { return }
            if self.elapsed < Double(s.seconds) { self.elapsed += 1 } else { self.next() }
        }
    }

    // MARK: Player
    func play(_ story: Story, queue newQueue: [Story]? = nil) {
        if let newQueue { queue = newQueue }
        currentStory = story
        elapsed = 0
        isPlaying = true
    }
    func togglePlay() { isPlaying.toggle() }
    func next() {
        guard let s = currentStory, let i = queue.firstIndex(of: s), i + 1 < queue.count else { isPlaying = false; return }
        play(queue[i + 1])
    }
    func previous() {
        guard let s = currentStory, let i = queue.firstIndex(of: s), i > 0 else { elapsed = 0; return }
        play(queue[i - 1])
    }
    var upcoming: Story? {
        guard let s = currentStory, let i = queue.firstIndex(of: s), i + 1 < queue.count else { return nil }
        return queue[i + 1]
    }

    // MARK: Likes
    func isLiked(_ s: Story) -> Bool { likedIDs.contains(s.id) }
    func toggleLike(_ s: Story) {
        if likedIDs.contains(s.id) { likedIDs.remove(s.id) } else { likedIDs.insert(s.id) }
    }

    // MARK: Journey
    func startJourney(_ route: StoryRoute) {
        activeRoute = route
        if let first = route.stories.first { play(first, queue: route.stories) }
        showJourney = true
    }
    func endJourney() {
        activeRoute = nil
        showJourney = false
        isPlaying = false
    }
}
