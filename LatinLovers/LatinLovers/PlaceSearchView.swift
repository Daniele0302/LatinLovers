//
//  PlaceSearchView.swift
//  LatinLovers
//
//  Type a venue name, search with Apple's MapKit, tap a result to pick it.
//

import SwiftUI
import MapKit

struct PlaceSearchView: View {
    let onPlaceSelected: (PlaceResult) -> Void
    @State private var searchText = ""
    @State private var results: [PlaceResult] = []
    @State private var isSearching = false
    @State private var message = ""
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack {
            HStack {
                TextField("Club, bar, dance school, city...", text: $searchText)
                    .textFieldStyle(.roundedBorder)
                    .autocorrectionDisabled()

                Button("Search", systemImage: "magnifyingglass") {
                    searchPlaces()
                }
                .buttonStyle(.glassProminent)
                .tint(Brand.red)
                .disabled(searchText.isEmpty || isSearching)
            }
            .padding(.horizontal)

            if isSearching {
                ProgressView("Searching...")
            }

            if !message.isEmpty {
                Text(message)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            List {
                ForEach(results) { place in
                    Button {
                        onPlaceSelected(place)
                        dismiss()
                    } label: {
                        VStack(alignment: .leading) {
                            Text(place.name)
                                .font(.headline)
                            Text(place.address)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .listStyle(.plain)
        }
        .navigationTitle("Find the Venue")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button(role: .cancel) {
                    dismiss()
                }
            }
        }
    }

    func searchPlaces() {
        results = []
        message = ""
        isSearching = true

        let request = MKLocalSearch.Request()
        request.naturalLanguageQuery = searchText

        Task {
            do {
                let response = try await MKLocalSearch(request: request).start()
                for item in response.mapItems {
                    let place = PlaceResult(
                        id: UUID().uuidString,
                        name: item.name ?? "Unknown place",
                        address: item.address?.fullAddress ?? "",
                        latitude: item.location.coordinate.latitude,
                        longitude: item.location.coordinate.longitude
                    )
                    results.append(place)
                }
                if results.isEmpty {
                    message = "No places found for \(searchText)."
                }
            } catch {
                message = "No places found for \(searchText)."
                print("😡 ERROR: Could not search for \(searchText). \(error.localizedDescription)")
            }
            isSearching = false
        }
    }
}

#Preview {
    NavigationStack {
        PlaceSearchView { place in
            print("Selected: \(place.name)")
        }
    }
}
