//
//  SearchBar.swift
//  MyApp
//
//  Created by Ninyee S on 11/28/26.
//

import Foundation
import SwiftUI

struct SearchBarRow: View {
    @Binding var query: String
    let onSearch: () -> Void

    var body: some View {
        HStack {
            TextField("Search", text: $query)
                .textFieldStyle(.roundedBorder)
                .onSubmit { onSearch() }

            Button("Search") {
                onSearch()
            }
        }
        .padding(.horizontal)
    }
}
