//
//  SectionCategories.swift
//  MyApp
//
//  Created by Ninyee S on 11/28/26.
//

import Foundation
import SwiftUI

struct CategoryInfo: Identifiable, Hashable {
    let id: String
    let webTitle: String
}

extension CategoryInfo {
    static let RandomEX = [
        CategoryInfo(id: "Aexample", webTitle: "Aexample"),
        CategoryInfo(id: "Bexample", webTitle: "Bexample"),
        CategoryInfo(id: "Zexample", webTitle: "Zexample"),
    ]
    
    init(from section: SectionData) {
        self.id = section.id
        self.webTitle = section.webTitle
    }
}

struct SectionCategories: View {
    let categories: [CategoryInfo]
    @Binding var selectedCategory: CategoryInfo?

    var sortedCategories: [CategoryInfo] {
        categories.sorted { $0.webTitle < $1.webTitle }
    }

    var body: some View {
        Picker("Select a Category", selection: $selectedCategory) {
            Text("Select a Category").tag(nil as CategoryInfo?)
                .foregroundStyle(Color.gray)

            ForEach(sortedCategories) { category in
                Text(category.webTitle).tag(category as CategoryInfo?)
            }
        }
        .padding(2)
        .overlay(RoundedRectangle(cornerRadius: 20)
            .stroke(.gray, lineWidth: 1))
    }
}

#Preview {
    SectionCategories(
        categories: CategoryInfo.RandomEX,
        selectedCategory: .constant(nil)
    )
}
