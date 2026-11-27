//
//  SongRequest.swift
//  LatinLovers
//
//  One song request ("dedica") that a listener sends to the radio.
//  Saved in the Firestore collection "requests".
//

import Foundation
import FirebaseFirestore

struct SongRequest: Codable, Identifiable {
    @DocumentID var id: String?
    var song = ""
    var artist = ""
    var genre = Genre.reggaeton
    var dedicatedTo = ""
    var message = ""
    var ownerUID: String?
}
