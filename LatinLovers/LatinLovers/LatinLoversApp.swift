//
//  LatinLoversApp.swift
//  LatinLovers
//
//  Radio LatinLovers - BCSwift Final Project, Fall 2026
//

import SwiftUI
import FirebaseCore

@main
struct LatinLoversApp: App {
    // init runs once, when the app launches.
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
