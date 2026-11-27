//
//  MainTabView.swift
//  LatinLovers
//
//  The main screen after login: four tabs.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            Tab("Radio", systemImage: "dot.radiowaves.left.and.right") {
                RadioView()
            }

            Tab("Requests", systemImage: "heart.text.square.fill") {
                RequestListView()
            }

            Tab("Events", systemImage: "party.popper.fill") {
                EventListView()
            }

            Tab("Map", systemImage: "map.fill") {
                EventMapView()
            }
        }
    }
}

#Preview {
    MainTabView()
}
