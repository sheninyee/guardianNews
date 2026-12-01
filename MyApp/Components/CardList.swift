//
//  CardList.swift
//  MyApp
//
//  Created by Ninyee S on 11/14/26.
//

import Foundation
import SwiftUI

struct CardList: View {
    let summaryCards: [SummaryCard]
    var body: some View {
        Spacer()
        VStack{
            ForEach(summaryCards) { summaryCard in
                NavigationLink {
                    CardPage(summaryCard: summaryCard)
                } label: {
                    Card(summaryCard: summaryCard)
                }
                .foregroundStyle(Color.black)
                .padding(.vertical, 2)
                .padding(.horizontal, 16)
            }
        }
        //.padding()
        //.border(Color.black)
        //.clipShape(RoundedRectangle(cornerRadius: 20))
        //.padding()

    }
}

#Preview {
    NavigationStack {
            CardList(summaryCards: SummaryCard.RandomEX)
    }
}
