//
//  NewsService.swift
//  MyApp
//
//  Created by Ninyee S on 11/17/26.
//

import Foundation
import SwiftUI

/*struct NewsService: View {
    let service: NetworkingService = NetworkingService()
    @State var news: [String]?
    
    var body: some View {
        NavigationStack {
            if let news {
                List(news, id: \.self) { poet in
                    Text(news)
                }
            } else {
                Text("News Not Available")
                    .font(.title2)
                    .foregroundStyle(.secondary)
                    .bold()
            }
        }
        .onAppear {
            Task {
                let response = try await service.getNews()
                news = response.authors
            }
        }
    }
//}*/
//
//
//
//class NetworkingService {
//    func getNews() async throws -> SummaryCard {
//        // Define URL
//        let baseURL = "https://content.guardianapis.com/"
//        let url = URL(string: "\(baseURL)")
//        guard let url = URL(string: "url") else {
//            fatalError("Invalid URL")
//        }
//
//        
//        do {
//            let (data, response) = try await URLSession.shared.data(from: url) // request data
//            
//            guard let httpResponse = response as? HTTPURLResponse else {
//                return
//            } // shows status codes
//            let response = try JSONDecoder().decode(SummaryCard.self, from: data) // actually decoding
//            
//            return response
//        } catch let error as URLError {
//            print("Network error: \(error.localizedDescription)")
//            throw error
//        } catch let error as DecodingError {
//            switch error {
//            case .typeMismatch(let any, let context):
//                print(context.debugDescription)
//            case .valueNotFound(let any, let context):
//                print(context.debugDescription)
//            case .keyNotFound(let codingKey, let context):
//                print(context.debugDescription)
//            case .dataCorrupted(let context):
//                print(context.debugDescription)
//            }
//            throw error
//        } catch {
//            print(error.localizedDescription)
//            throw error
//        }
//    }
//}
