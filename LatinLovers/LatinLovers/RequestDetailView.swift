//
//  RequestDetailView.swift
//  LatinLovers
//
//  Add a new song request, or look at (and edit, if it is mine) a saved one.
//  Anyone can play a 30-second preview of the song from Apple Music.
//

import SwiftUI
import AVFoundation
import FirebaseAuth
import FirebaseFirestore

struct RequestDetailView: View {
    @State var request: SongRequest
    @State private var player: AVPlayer?
    @State private var track: ITunesTrack?
    @State private var isSearching = false
    @State private var previewMessage = ""
    @Environment(\.dismiss) private var dismiss

    // A new request (no owner yet) or one I created can be edited.
    var canEdit: Bool {
        return request.ownerUID == nil || request.ownerUID == Auth.auth().currentUser?.uid
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Song")
                    .bold()
                TextField("Song title", text: $request.song)
                    .textFieldStyle(.roundedBorder)

                Text("Artist")
                    .bold()
                TextField("Artist", text: $request.artist)
                    .textFieldStyle(.roundedBorder)

                Picker("Channel", selection: $request.genre) {
                    ForEach(Genre.allCases) { genre in
                        Text(genre.label)
                            .tag(genre)
                    }
                }

                Text("Dedicated to")
                    .bold()
                TextField("A friend, your partner, your city...", text: $request.dedicatedTo)
                    .textFieldStyle(.roundedBorder)

                Text("Message for the DJ")
                    .bold()
                TextField("Write your message", text: $request.message, axis: .vertical)
                    .textFieldStyle(.roundedBorder)
            }
            .disabled(!canEdit)

            HStack {
                Button("Play Preview", systemImage: "play.fill") {
                    playPreview()
                }

                Button("Stop", systemImage: "stop.fill") {
                    player?.pause()
                }
            }
            .buttonStyle(.glassProminent)
            .tint(Brand.red)
            .disabled(request.song.isEmpty || isSearching)

            if isSearching {
                ProgressView("Searching Apple Music...")
            }

            if let track {
                HStack(spacing: 12) {
                    AsyncImage(url: URL(string: track.artworkUrl100 ?? "")) { image in
                        image
                            .resizable()
                            .scaledToFit()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 60, height: 60)
                    .clipShape(.rect(cornerRadius: 8))

                    VStack(alignment: .leading) {
                        Text(track.trackName)
                            .font(.headline)
                        Text(track.artistName)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Text("Preview provided by Apple Music")
                            .font(.caption2)
                            .foregroundStyle(.secondary)
                    }
                }
            }

            if !previewMessage.isEmpty {
                Text(previewMessage)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding()
        .navigationTitle(request.id == nil ? "New Request" : "Request")
        .navigationBarBackButtonHidden()
        .onDisappear {
            player?.pause()
        }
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
                .disabled(request.song.isEmpty || !canEdit)
            }
        }
    }

    func saveData() {
        Task {
            do {
                let requests = Firestore.firestore().collection(CollectionName.requests.rawValue)
                var document = requests.document()
                if let id = request.id {
                    document = requests.document(id)
                }
                if request.ownerUID == nil {
                    request.ownerUID = Auth.auth().currentUser?.uid
                }
                let data = try Firestore.Encoder().encode(request)
                try await document.setData(data)
                dismiss()
            } catch {
                print("😡 ERROR: Could not save \(request.song). \(error.localizedDescription)")
            }
        }
    }

    func playPreview() {
        player?.pause()
        track = nil
        previewMessage = ""

        // URLComponents builds a safe web address, even with spaces and accents.
        var components = URLComponents(string: "https://itunes.apple.com/search")
        components?.queryItems = [
            URLQueryItem(name: "term", value: "\(request.song) \(request.artist)"),
            URLQueryItem(name: "media", value: "music"),
            URLQueryItem(name: "entity", value: "song"),
            URLQueryItem(name: "limit", value: "1")
        ]
        guard let url = components?.url else {
            print("😡 ERROR: Could not build the search address for \(request.song)")
            return
        }

        isSearching = true

        Task {
            do {
                let (data, _) = try await URLSession.shared.data(from: url)
                let response = try JSONDecoder().decode(ITunesSearchResponse.self, from: data)
                isSearching = false

                guard let firstTrack = response.results.first else {
                    previewMessage = "No preview found for \(request.song)."
                    return
                }
                guard let previewAddress = firstTrack.previewUrl, let previewURL = URL(string: previewAddress) else {
                    previewMessage = "No preview found for \(request.song)."
                    return
                }

                track = firstTrack
                player = AVPlayer(url: previewURL)
                player?.play()
            } catch {
                isSearching = false
                previewMessage = "Could not reach Apple Music. Check your connection."
                print("😡 ERROR: Could not get a preview for \(request.song). \(error.localizedDescription)")
            }
        }
    }
}

#Preview {
    NavigationStack {
        RequestDetailView(request: SongRequest())
    }
}
