//
//  RequestRowView.swift
//  LatinLovers
//
//  One row in the RequestListView.
//

import SwiftUI

struct RequestRowView: View {
    let request: SongRequest

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: request.genre.symbol)
                .font(.title2)
                .foregroundStyle(.white)
                .frame(width: 44, height: 44)
                .background(request.genre.color)
                .clipShape(.rect(cornerRadius: 10))

            VStack(alignment: .leading) {
                Text(request.song)
                    .font(.headline)

                Text(request.artist)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                if !request.dedicatedTo.isEmpty {
                    Text("For \(request.dedicatedTo)")
                        .font(.caption)
                        .foregroundStyle(Brand.red)
                }
            }
        }
    }
}

#Preview {
    RequestRowView(request: SongRequest())
}
