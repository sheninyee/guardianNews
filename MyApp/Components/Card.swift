//
//  Card.swift
//  MyApp
//
//  Created by Ninyee S on 11/14/26.
//

import Foundation
import SwiftUI

struct SummaryCard: Identifiable {
    let id = UUID()
    let webTitle: String
    let trailText: String
    let webUrl: String
    var category: String? = nil
    var tagTitle: String? = nil
    var bodyText: String? = nil
}

extension SummaryCard {
    static let RandomEX = [
        SummaryCard(
            webTitle: "Some random news title",
            trailText: "Some random summary of a news article, including key points and some additional information that could be added to help understand what has actually occurred.",
            webUrl: "https://speechpact.com",
            category: "Aexample",
            tagTitle: "speech",
            bodyText: "Speech Pact is an articulation trainer where you can practice and do lots of great things to improve what you do and how. I believe you can do so well. Let's have fun together."),
        SummaryCard(
            webTitle: "Another random news title",
            trailText: "Another random summary of a news article, including key points and some additional information that could be added to help understand what has actually occurred.",
            webUrl: "https://example.com/?page=2"),
        SummaryCard(
            webTitle: "bleb",
            trailText: "bleb bleb bleb bleb bleb bleb bleb bleb, bleb bleb bleb bleb bleb bleb bleb bleb bleb bleb bleb bleb bleb bleb bleb bleb bleb bleb.",
            webUrl: "https://example.com/?page=bleb"),
        SummaryCard(
            webTitle: "A third random news title",
            trailText: "And Another random summary of a news article, including key points and some additional information that could be added to help understand what has actually occurred.",
            webUrl: "https://example.com/?page=3")
    ]
    init(from news: NewsData) {
        self.webTitle = news.webTitle
        self.trailText = news.fields?.trailText ?? ""
        self.webUrl = news.webUrl
        self.category = news.sectionName
        self.tagTitle = news.tags?.first?.webTitle
        self.bodyText = news.fields?.bodyText
    }
}

// strip <Strong> etc from json
extension String {
    var strippingHTML: String {
        guard let data = self.data(using: .utf8) else { return self }
        let options: [NSAttributedString.DocumentReadingOptionKey: Any] = [
            .documentType: NSAttributedString.DocumentType.html,
            .characterEncoding: String.Encoding.utf8.rawValue
        ]
        if let attributed = try? NSAttributedString(data: data, options: options, documentAttributes: nil) {
            return attributed.string.trimmingCharacters(in: .whitespacesAndNewlines)
        }
        return self
    }
}

struct Card: View {
    let summaryCard: SummaryCard

    var body: some View {
        VStack{
            HStack {
                Text("\(summaryCard.webTitle) ")
                    .frame(alignment: .leading)
                    .font(.headline)
                    .padding(2)
                Spacer()
            }
            HStack {
                Text("\(summaryCard.trailText)")
                    //.font(.subheadline)
                    .multilineTextAlignment(.leading)
                    .lineLimit(3)
                    .padding(2)
            }
            if let url = URL(string: summaryCard.webUrl) {
                Link(destination: url) {
                    HStack {
                        Spacer()
                        Text("Source")
                            .foregroundStyle(Color.blue)
                        Image(systemName: "arrow.up.right")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 10)
                            .foregroundStyle(Color.blue)
                    }
                }
            }
        }
        .padding()
        .overlay(RoundedRectangle(cornerRadius: 20)
            .stroke(.black, lineWidth: 1))
        //.border(Color.black)
    }
}

#Preview {
    Card(summaryCard: SummaryCard.RandomEX[0])
}
