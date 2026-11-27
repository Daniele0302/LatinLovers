//
//  Genre.swift
//  LatinLovers
//
//  The six music channels of Radio LatinLovers.
//

import SwiftUI

enum Genre: String, CaseIterable, Identifiable, Codable {
    case reggaeton, latinPop, bachata, salsa, cumbia, merengue

    var id: String {
        return rawValue
    }

    var label: String {
        switch self {
        case .reggaeton:
            return "Reggaeton"
        case .latinPop:
            return "Latin Pop"
        case .bachata:
            return "Bachata"
        case .salsa:
            return "Salsa"
        case .cumbia:
            return "Cumbia"
        case .merengue:
            return "Merengue"
        }
    }

    var tagline: String {
        switch self {
        case .reggaeton:
            return "Perreo & urban"
        case .latinPop:
            return "Latin pop hits"
        case .bachata:
            return "Corazón y sensualidad"
        case .salsa:
            return "Caribbean rhythm"
        case .cumbia:
            return "Sonidos tropicales"
        case .merengue:
            return "Fast & festive"
        }
    }

    var symbol: String {
        switch self {
        case .reggaeton:
            return "flame.fill"
        case .latinPop:
            return "heart.fill"
        case .bachata:
            return "guitars.fill"
        case .salsa:
            return "party.popper.fill"
        case .cumbia:
            return "sun.max.fill"
        case .merengue:
            return "bolt.fill"
        }
    }

    var color: Color {
        switch self {
        case .reggaeton:
            return .red
        case .latinPop:
            return .pink
        case .bachata:
            return .purple
        case .salsa:
            return .orange
        case .cumbia:
            return .green
        case .merengue:
            return .blue
        }
    }
}
