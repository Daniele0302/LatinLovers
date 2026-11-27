//
//  PlaceSearchButton.swift
//  LatinLovers
//
//  A button that opens PlaceSearchView and hands back the place the user picks.
//  Same way to call it as the Week 13 file: PlaceSearchButton("Title") { place in … }
//  but it now uses Apple's MapKit search, which is free and needs no API key.
//

import SwiftUI

struct PlaceSearchButton: View {
    let buttonText: String
    let onPlaceSelected: (PlaceResult) -> Void
    @State private var sheetIsPresented = false

    init(_ buttonText: String = "Search for a Place", onPlaceSelected: @escaping (PlaceResult) -> Void) {
        self.buttonText = buttonText
        self.onPlaceSelected = onPlaceSelected
    }

    var body: some View {
        Button(buttonText, systemImage: "magnifyingglass") {
            sheetIsPresented = true
        }
        .sheet(isPresented: $sheetIsPresented) {
            NavigationStack {
                PlaceSearchView(onPlaceSelected: onPlaceSelected)
            }
        }
    }
}

#Preview {
    PlaceSearchButton("Find the Venue") { place in
        print("Selected: \(place.name)")
    }
}
