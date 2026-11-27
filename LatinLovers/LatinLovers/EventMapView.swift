//
//  EventMapView.swift
//  LatinLovers
//
//  Every Latin night on one map, with one Marker per event.
//

import SwiftUI
import MapKit
import FirebaseFirestore

struct EventMapView: View {
    @FirestoreQuery(collectionPath: CollectionName.events.rawValue) private var events: [Event]
    @State private var cameraPosition: MapCameraPosition = .automatic

    var body: some View {
        NavigationStack {
            Map(position: $cameraPosition) {
                ForEach(events) { event in
                    Marker(event.name, systemImage: event.genre.symbol, coordinate: event.coordinate)
                        .tint(event.genre.color)
                }
            }
            .navigationTitle("Latin Map")
        }
    }
}

#Preview {
    EventMapView()
}
