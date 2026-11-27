//
//  RequestListView.swift
//  LatinLovers
//
//  Every song request, live for every user (Cloud Firestore).
//

import SwiftUI
import FirebaseFirestore

struct RequestListView: View {
    @FirestoreQuery(collectionPath: CollectionName.requests.rawValue) private var requests: [SongRequest]
    @State private var sheetIsPresented = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(requests) { request in
                    NavigationLink {
                        RequestDetailView(request: request)
                    } label: {
                        RequestRowView(request: request)
                    }
                    .swipeActions {
                        Button("Delete", systemImage: "trash", role: .destructive) {
                            deleteData(request)
                        }
                    }
                }
            }
            .listStyle(.plain)
            .navigationTitle("Song Requests")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add", systemImage: "plus") {
                        sheetIsPresented = true
                    }
                }
            }
            .sheet(isPresented: $sheetIsPresented) {
                NavigationStack {
                    RequestDetailView(request: SongRequest())
                }
            }
        }
    }

    func deleteData(_ request: SongRequest) {
        guard let id = request.id else {
            print("😡 ERROR: Tried to delete a request that has no id.")
            return
        }

        Task {
            do {
                try await Firestore.firestore().collection(CollectionName.requests.rawValue).document(id).delete()
            } catch {
                print("😡 ERROR: Could not delete \(request.song). \(error.localizedDescription)")
            }
        }
    }
}

#Preview {
    RequestListView()
}
