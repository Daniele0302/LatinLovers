//
//  EventRowView.swift
//  LatinLovers
//
//  One row in the EventListView.
//

import SwiftUI

struct EventRowView: View {
    let event: Event

    var body: some View {
        HStack(spacing: 12) {
            // URL(string:) is nil when there is no photo yet, so the placeholder shows.
            AsyncImage(url: URL(string: event.imageURL)) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                Image(systemName: event.genre.symbol)
                    .font(.title2)
                    .foregroundStyle(.white)
            }
            .frame(width: 60, height: 60)
            .background(event.genre.color)
            .clipShape(.rect(cornerRadius: 10))

            VStack(alignment: .leading) {
                Text(event.name)
                    .font(.headline)

                Text(event.date.formatted(date: .abbreviated, time: .shortened))
                    .font(.subheadline)

                Text(event.placeName)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    EventRowView(event: Event())
}
