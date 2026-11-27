//
//  EventDetailView.swift
//  LatinLovers
//
//  Add a new Latin night, or look at (and edit, if it is mine) a saved one:
//  name, date, channel, and venue (Apple MapKit search + map).
//

import SwiftUI
import MapKit
import FirebaseAuth
import FirebaseFirestore

struct EventDetailView: View {
    @State var event: Event
    @State private var cameraPosition: MapCameraPosition = .automatic
    @Environment(\.dismiss) private var dismiss

    // A new event (no owner yet) or one I created can be edited.
    var canEdit: Bool {
        return event.ownerUID == nil || event.ownerUID == Auth.auth().currentUser?.uid
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text("Event name")
                    .bold()
                TextField("Reggaeton Night", text: $event.name)
                    .textFieldStyle(.roundedBorder)

                DatePicker("Date", selection: $event.date)

                Picker("Channel", selection: $event.genre) {
                    ForEach(Genre.allCases) { genre in
                        Text(genre.label)
                            .tag(genre)
                    }
                }

                Text("Venue")
                    .bold()

                if canEdit {
                    PlaceSearchButton("Find the Venue") { place in
                        event.placeName = place.name
                        event.address = place.address
                        event.latitude = place.latitude
                        event.longitude = place.longitude
                        cameraPosition = .region(MKCoordinateRegion(center: event.coordinate, latitudinalMeters: 1000, longitudinalMeters: 1000))
                    }
                }

                if !event.placeName.isEmpty {
                    Text(event.placeName)
                        .font(.headline)

                    Text(event.address)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    Map(position: $cameraPosition) {
                        Marker(event.placeName, coordinate: event.coordinate)
                    }
                    .frame(height: 250)
                    .clipShape(.rect(cornerRadius: 16))
                }
            }
            .padding()
            .disabled(!canEdit)
        }
        .navigationTitle(event.id == nil ? "New Event" : "Event")
        .navigationBarBackButtonHidden()
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button(role: .cancel) {
                    dismiss()
                }
            }

            ToolbarItem(placement: .confirmationAction) {
                Button(role: .confirm) {
                    saveData()
                }
                .disabled(event.name.isEmpty || event.placeName.isEmpty || !canEdit)
            }
        }
    }

    func saveData() {
        Task {
            do {
                let events = Firestore.firestore().collection(CollectionName.events.rawValue)
                var document = events.document()
                if let id = event.id {
                    document = events.document(id)
                }
                if event.ownerUID == nil {
                    event.ownerUID = Auth.auth().currentUser?.uid
                }
                let data = try Firestore.Encoder().encode(event)
                try await document.setData(data)
                dismiss()
            } catch {
                print("😡 ERROR: Could not save \(event.name). \(error.localizedDescription)")
            }
        }
    }
}

#Preview {
    NavigationStack {
        EventDetailView(event: Event())
    }
}
