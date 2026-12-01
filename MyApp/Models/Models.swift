//
//  Models.swift
//  MyApp
//
//  Created by Ninyee S on 11/29/26.
//

//GUARDIAN API RESPONSES:

//1 Editions  → Default

//2 Single Item → Navigation / routing

//3 Sections → categories to filter by

//4 Tags → better categories to filter by

//5 Content → Searching

import Foundation

// Editions
struct EditionsDecoding: Codable {
    let response: EditionsResponse
}

struct EditionsResponse: Codable {
    let results: [EditionData]
}

struct EditionData: Codable, Identifiable {
    let id: String
    let edition: String
    let webTitle: String?
    let path: String?
}


// Single Item
struct SingleItemDecoding: Codable {
    let response: SingleItemResponse
}

struct SingleItemResponse: Codable {
    let content: NewsData?
    let mostViewed: [NewsData]?
}

struct NewsData: Codable, Identifiable {
    let id: String
    let webTitle: String
    let webUrl: String
    let sectionId: String?
    let sectionName: String?
    let fields: NewsFields?
    let tags: [TagData]?
}

struct NewsFields: Codable {
    let trailText: String?
    let bodyText: String?
}


// Sections
struct SectionsDecoding: Codable {
    let response: SectionsResponse
}

struct SectionsResponse: Codable {
    let results: [SectionData]
}

struct SectionData: Codable, Identifiable {
    let id: String
    let webTitle: String
}


// Tags
struct TagsDecoding: Codable {
    let response: TagsResponse
}

struct TagsResponse: Codable {
    let results: [TagData]
}

struct TagData: Codable, Identifiable {
    let id: String
    let type: String?
    let webTitle: String
    let sectionId: String?
    let sectionName: String?
}


// Content - repeat SingleItem's NewsData
struct ContentDecoding: Codable {
    let response: ContentResponse
}

struct ContentResponse: Codable {
    let results: [NewsData]
}
