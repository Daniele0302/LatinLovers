//
//  RadioView.swift
//  LatinLovers
//
//  The radio's home: logo, jingle player, and the six channels.
//

import SwiftUI
import AVFAudio
import FirebaseAuth

struct RadioView: View {
    @State private var audioPlayer: AVAudioPlayer?
    let columns = [GridItem(.adaptive(minimum: 150))]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    Image(ImageName.logo.rawValue)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 220)
                        .clipShape(.rect(cornerRadius: 24))
                        .shadow(radius: 10)

                    Text("ON AIR")
                        .font(.custom(Brand.fontName, size: 40))
                        .bold()
                        .foregroundStyle(Brand.red)

                    Text("Reggaeton, bachata, salsa and talk. The voice of Latin music in Italy.")
                        .font(.headline)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)

                    HStack {
                        Button("Play Jingle", systemImage: "play.fill") {
                            playSound(soundName: SoundName.jingle.rawValue)
                        }

                        Button("Stop", systemImage: "stop.fill") {
                            audioPlayer?.stop()
                        }
                    }
                    .buttonStyle(.glassProminent)
                    .tint(Brand.red)

                    Text("Our Channels")
                        .font(.title2)
                        .bold()

                    LazyVGrid(columns: columns) {
                        ForEach(Genre.allCases) { genre in
                            GenreCardView(genre: genre)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Radio LatinLovers")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Sign Out", systemImage: "rectangle.portrait.and.arrow.right") {
                        signOut()
                    }
                }
            }
        }
    }

    func playSound(soundName: String) {
        audioPlayer?.stop()

        guard let soundFile = NSDataAsset(name: soundName) else {
            print("😡 ERROR: Could not read file named \(soundName)")
            return
        }

        do {
            audioPlayer = try AVAudioPlayer(data: soundFile.data)
            audioPlayer?.play()
        } catch {
            print("😡 ERROR: Could not create the audio player for \(soundName). \(error.localizedDescription)")
        }
    }

    func signOut() {
        audioPlayer?.stop()
        do {
            try Auth.auth().signOut()
        } catch {
            print("😡 ERROR: Could not sign out. \(error.localizedDescription)")
        }
    }
}

#Preview {
    RadioView()
}
