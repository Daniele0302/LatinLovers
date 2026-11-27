import Foundation

// What PlaceSearchButton hands back after the user picks a place.
// (Same file as the Week 13 Hackathon app.)
struct PlaceResult: Identifiable, Hashable {
    let id: String // a unique id for this search result
    let name: String // for example "Boston College"
    let address: String // for example "140 Commonwealth Ave, Chestnut Hill, MA 02467, USA"
    let latitude: Double
    let longitude: Double
}
