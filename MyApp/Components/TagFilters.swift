//
//  TagFilters.swift
//  MyApp
//
//  Created by Ninyee S on 11/28/26.
//

import Foundation
import SwiftUI

struct TagInfo: Identifiable, Hashable {
    let id: String
    let webTitle: String
}

extension TagInfo {
    static let RandomEX = [
        TagInfo(id: "Aid", webTitle: "Aname"),
        TagInfo(id: "Bid", webTitle: "Bname"),
        TagInfo(id: "Cid", webTitle: "Cname"),
        TagInfo(id: "Zid", webTitle: "Zname"),
    ]
    init(from tag: TagData) {
        self.id = tag.id
        self.webTitle = tag.webTitle
    }
}

struct TagFilters: View {
    let tags: [TagInfo]
    @Binding var selectedTag: TagInfo?

    var body: some View {
            Picker("Select a Tag", selection: $selectedTag) {
                Text("Select a Tag").tag(nil as TagInfo?)
                    .foregroundStyle(Color.gray)

                ForEach(tags) { tag in
                    Text(tag.webTitle).tag(tag as TagInfo?)
                }
            }
            .padding(2)
            .overlay(RoundedRectangle(cornerRadius: 20)
                .stroke(.gray, lineWidth: 1))
    }
}

#Preview {
    TagFilters(
        tags: TagInfo.RandomEX,
        selectedTag: .constant(nil)
    )
}
