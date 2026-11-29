# Radio LatinLovers 📻

**The voice of Latin music in Italy, now on iPhone.**

Radio LatinLovers is a web radio project I started for reggaeton and Latin music fans in Italy. This app is the community side of the radio. Listeners log in, send song requests with a dedication to the DJ, listen to a 30-second preview of each song, and share Latin nights (parties, concerts, dance classes) with the venue on a map. Everything is saved in the cloud, so every user sees new requests and events right away.

Built by Daniele Malerba for BZAN2165 *AI-based iOS Development for All* at Boston College, Fall 2026.

## Demo video

[![Watch the 60-second demo](https://img.youtube.com/vi/_9ZCCPBBy9E/hqdefault.jpg)](https://youtu.be/_9ZCCPBBy9E)

Click the picture to watch the 60-second demo on YouTube: https://youtu.be/_9ZCCPBBy9E

## Screenshots

| Radio | Requests | Events | Map |
|---|---|---|---|
| <img src="screenshots/radio.png" width="200"> | <img src="screenshots/requests.png" width="200"> | <img src="screenshots/events.png" width="200"> | <img src="screenshots/map.png" width="200"> |

## What the app does

- **Log in** with email and password
- **Radio tab:** play the radio jingle and browse the six channels (Reggaeton, Latin Pop, Bachata, Salsa, Cumbia, Merengue)
- **Requests tab:** send a song request with a dedication and a message for the DJ. All users see the list update live. Tap Play Preview to hear 30 seconds of the song from Apple Music
- **Events tab:** add a Latin night with a date, a channel and the venue. The venue comes from an Apple Maps search and is shown on a map
- **Map tab:** every event on one map, colored by music channel
- Only the person who created a request or an event can change or delete it

## Technologies used

- Swift and SwiftUI
- Firebase Authentication (sign up, log in, sign out)
- Cloud Firestore (create, read, update, delete, with live updates on every device)
- Firestore Security Rules (only the creator can edit their items)
- iTunes Search API with URLSession, Codable and JSONDecoder, plus AVPlayer for the 30-second previews
- MapKit: MKLocalSearch for the venue search, Map and Marker to show it
- TabView, NavigationStack, List, sheets and toolbars
- Enums with computed properties, structs, and reusable views (GenreCardView, RequestRowView, EventRowView)
- AVAudioPlayer for the jingle
- Built with AI help (Claude), following the course AGENTS.md rules

## Contact

Daniele Malerba
- LinkedIn: [daniele-malerba](https://www.linkedin.com/in/daniele-malerba-996509227/)
- GitHub: [daniele0302](https://github.com/daniele0302)
- Website: [daniele0302.github.io/radio-latinlovers](https://daniele0302.github.io/radio-latinlovers/)
