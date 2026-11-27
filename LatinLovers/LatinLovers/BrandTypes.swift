//
//  BrandTypes.swift
//  LatinLovers
//
//  Small enums used by many screens: names in the Assets catalog,
//  Firestore collection names, and the radio's colors and font.
//

import SwiftUI

// Images in the Assets catalog (no "magic Strings").
enum ImageName: String {
    case logo
}

// Sounds in the Assets catalog, saved as data assets.
enum SoundName: String {
    case jingle
}

// Firestore collections used by more than one view.
enum CollectionName: String {
    case requests
    case events
}

// The radio's brand: the same red and font as the website.
enum Brand {
    static let red = Color(red: 0.88, green: 0.06, blue: 0.11)
    static let fontName = "Oswald"
}
