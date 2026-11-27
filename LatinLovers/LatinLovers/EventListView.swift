//
//  EventListView.swift
//  LatinLovers
//
//  Latin nights shared by the community (Cloud Firestore).
//

import SwiftUI
import FirebaseFirestore

struct EventListView: View {
    @FirestoreQuery(collectionPath: CollectionName.events.rawValue) private var events: [Event]
    @State private var sheetIsPresented = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(events) { event in
                    NavigationLink {
                        EventDetailView(event: event)
                    } label: {
                        EventRowView(event: event)
                    }
                    .swipeActions {
                        Button("Delete", systemImage: "trash", role: .destructive) {
                            deleteData(event)
                        }
                    }
                }
            }
            .listStyle(.plain)
            .navigationTitle("Latin Nights")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add", systemImage: "plus") {
                        sheetIsPresented = true
                    }
                }
            }
            .sheet(isPresented: $sheetIsPresented) {
                NavigationStack {
                    EventDetailView(event: Event())
                }
            }
        }
    }

    func deleteData(_ event: Event) {
        guard let id = event.id else {
            print("😡 ERROR: Tried to delete an event that has no id.")
            return
        }

        Task {
            do {
                try await Firestore.firestore().collection(CollectionName.events.rawValue).document(id).delete()
            } catch {
                print("😡 ERROR: Could not delete \(event.name). \(error.localizedDescription)")
            }
        }
    }
}

#Preview {
    EventListView()
}
