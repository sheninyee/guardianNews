//
//  CardPage.swift
//  MyApp
//
//  Created by Ninyee S on 11/28/26.
//

import Foundation
import SwiftUI

struct CardPage: View {
    let summaryCard: SummaryCard
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                Text(summaryCard.webTitle)
                    .font(.largeTitle)
                    .padding(.vertical, 12)
                Text("Summary")
                    .font(.headline)
                Text("\(summaryCard.trailText)")
                    .padding(.vertical, 8)
                if !summaryCard.webUrl.isEmpty,
                   let url = URL(string: summaryCard.webUrl) {
                    Link(summaryCard.webUrl, destination: url)
                        .foregroundStyle(.tint)
                } else {
                    Text(summaryCard.webUrl.isEmpty ? "No link available" : summaryCard.webUrl)
                        .foregroundStyle(.secondary)
                }
                Text("")
                    .font(.caption2)
                    .padding(.vertical, 1)
                Text("Category:")
                    .font(.headline)
                Text(summaryCard.category ?? "None")
                Text("")
                    .padding(.vertical, 1)
                Text("Tags")
                    .font(.headline)
                Text(summaryCard.tagTitle ?? "None")
                Text("")
                    .padding(.vertical, 1)
                Text("Full Text:")
                    .font(.headline)
                Text(summaryCard.bodyText ?? "No text available. Please try the link instead: ")
                if !summaryCard.webUrl.isEmpty,
                   let url = URL(string: summaryCard.webUrl) {
                    Link(summaryCard.webUrl, destination: url)
                        .foregroundStyle(.tint)
                } else {
                    Text(summaryCard.webUrl.isEmpty ? "No link available" : summaryCard.webUrl)
                        .foregroundStyle(.secondary)
                }

            }
            .frame(alignment: .leading)
            .padding()
        }
    }
}

#Preview {
    CardPage(summaryCard: SummaryCard.RandomEX[0])
}
