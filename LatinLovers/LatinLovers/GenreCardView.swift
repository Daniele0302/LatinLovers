//
//  GenreCardView.swift
//  LatinLovers
//
//  One channel tile in the RadioView grid.
//

import SwiftUI

struct GenreCardView: View {
    let genre: Genre

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Image(systemName: genre.symbol)
                .font(.title)

            Text(genre.label)
                .font(.headline)

            Text(genre.tagline)
                .font(.caption)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .foregroundStyle(.white)
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(genre.color)
        .clipShape(.rect(cornerRadius: 16))
    }
}

#Preview {
    GenreCardView(genre: .bachata)
}
