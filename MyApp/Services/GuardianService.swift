//
//  GuardianService.swift
//  MyApp
//
//  Created by Ninyee S on 11/30/26.
//


import Foundation

class GuardianService {
    let apiKey = "02642d29-c613-4ccc-a51a-0c4efb2bba18" // for submission

    private func performRequest<T: Decodable>(url: URL, as type: T.Type) async throws -> T {
        do {
            let (data, response) = try await URLSession.shared.data(from: url)

            if let httpResponse = response as? HTTPURLResponse,
               !(200...299).contains(httpResponse.statusCode) {
                print("HTTP error: status code \(httpResponse.statusCode)")
            }

            return try JSONDecoder().decode(T.self, from: data)
        } catch let error as URLError {
            print("Network error: \(error.localizedDescription)")
            throw error
        } catch let error as DecodingError {
            switch error {
            case .typeMismatch(_, let context):
                print("Decoding type mismatch: \(context.debugDescription)")
            case .valueNotFound(_, let context):
                print("Decoding value not found: \(context.debugDescription)")
            case .keyNotFound(_, let context):
                print("Decoding key not found: \(context.debugDescription)")
            case .dataCorrupted(let context):
                print("Decoding data corrupted: \(context.debugDescription)")
            @unknown default:
                print("Unknown decoding error: \(error.localizedDescription)")
            }
            throw error
        } catch {
            print("Unexpected error: \(error.localizedDescription)")
            throw error
        }
    }

    func fetchEditions() async throws -> [EditionData] {
        let urlString = "https://content.guardianapis.com/editions?api-key=\(apiKey)"
        guard let url = URL(string: urlString) else { return [] }

        let decoded = try await performRequest(url: url, as: EditionsDecoding.self)
        return decoded.response.results
    }

    func fetchSingleItem(id: String) async throws -> NewsData? {
        let safeId = id.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? id
        let urlString = "https://content.guardianapis.com/\(safeId)?show-fields=trailText,bodyText&api-key=\(apiKey)"
        guard let url = URL(string: urlString) else { return nil }

        let decoded = try await performRequest(url: url, as: SingleItemDecoding.self)
        return decoded.response.content
    }

    func fetchSections() async throws -> [SectionData] {
        let urlString = "https://content.guardianapis.com/sections?api-key=\(apiKey)"
        guard let url = URL(string: urlString) else { return [] }

        let decoded = try await performRequest(url: url, as: SectionsDecoding.self)
        return decoded.response.results
    }

    func fetchTags(query: String = "") async throws -> [TagData] {
        let safeQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
        let urlString = "https://content.guardianapis.com/tags?q=\(safeQuery)&api-key=\(apiKey)"
        guard let url = URL(string: urlString) else { return [] }

        let decoded = try await performRequest(url: url, as: TagsDecoding.self)
        return decoded.response.results
    }

    func searchContent(query: String, sectionId: String? = nil, tagId: String? = nil) async throws -> [NewsData] {
        let safeQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? query
        var urlString = "https://content.guardianapis.com/search?q=\(safeQuery)&show-fields=trailText,bodyText&api-key=\(apiKey)"

        if let sectionId, !sectionId.isEmpty {
            let safeSection = sectionId.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? sectionId
            urlString += "&section=\(safeSection)"
        }
        if let tagId, !tagId.isEmpty {
            let safeTag = tagId.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? tagId
            urlString += "&tag=\(safeTag)"
        }

        guard let url = URL(string: urlString) else { return [] }

        let decoded = try await performRequest(url: url, as: ContentDecoding.self)
        return decoded.response.results
    }
}
