//
//  ITunesTrack.swift
//  LatinLovers
//
//  The shape of Apple's iTunes Search answer, so JSONDecoder can read it.
//  Example address: https://itunes.apple.com/search?term=gasolina&entity=song&limit=1
//

import Foundation

// The whole answer: a list of results.
struct ITunesSearchResponse: Codable {
    var results: [ITunesTrack] = []
}

// One song in the answer. Only the fields we use; Apple sends many more.
struct ITunesTrack: Codable {
    var trackName = ""
    var artistName = ""
    var previewUrl: String?      // the 30-second preview (some songs have none)
    var artworkUrl100: String?   // the album cover, 100 x 100 pixels
}
