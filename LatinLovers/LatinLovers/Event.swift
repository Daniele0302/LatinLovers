//
//  Event.swift
//  LatinLovers
//
//  One Latin night (party, concert, dance class) with its place and photo.
//  Saved in the Firestore collection "events". The photo is in Cloud Storage.
//

import Foundation
import FirebaseFirestore
import CoreLocation

struct Event: Codable, Identifiable {
    @DocumentID var id: String?
    var name = ""
    var date = Date()
    var genre = Genre.reggaeton
    var placeName = ""
    var address = ""
    var latitude = 0.0
    var longitude = 0.0
    var imageURL = ""
    var ownerUID: String?

    // Computed, so it is not saved in Firestore.
    var coordinate: CLLocationCoordinate2D {
        return CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
