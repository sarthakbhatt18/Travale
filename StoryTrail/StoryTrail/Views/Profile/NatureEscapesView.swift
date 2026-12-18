import SwiftUI

struct NatureEscapesView: View {
    @State private var places = SampleData.naturePlaces

    private func mapsURL(_ name: String) -> URL {
        let q = name.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        return URL(string: "http://maps.apple.com/?q=\(q)")!
    }

    var body: some View {
        List {
            Section {
                Text("3 Places in Dehradun. Serene waterfalls and lush green treks for a refreshing adventure.")
                    .font(.subheadline).foregroundStyle(.secondary)
            }
            Section {
                ForEach(places) { p in
                    VStack(alignment: .leading, spacing: 6) {
                        Text(p.name).font(.headline)
                        Text(p.blurb).font(.subheadline).foregroundStyle(.secondary)
                        HStack {
                            Label(String(format: "%.1f Stars", p.rating), systemImage: "star.fill")
                                .font(.caption).foregroundStyle(Color.brandAccent)
                            Spacer()
                            Link("Directions", destination: mapsURL(p.name)).font(.caption)
                        }
                    }
                }
                .onDelete { places.remove(atOffsets: $0) }
                Button("+ Add place") {}
            }
        }
        .navigationTitle("Nature Escapes")
        .toolbar {
            ShareLink(item: places.map(\.name).joined(separator: ", ")) { Text("Share list") }
        }
    }
}
