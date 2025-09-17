//
//  NewsItem.swift
//  TopList
//
//  Created by Aji Prakosa on 17/09/25.
//

import Foundation

struct NewsItem: Identifiable, Decodable {
    let id: String
    let title: String
    let body: String
    let source: String
    let publishedAt: Date
    let imageUrl: String
    let categories: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case body
        case source
        case publishedAt = "published_on"
        case imageUrl = "imageurl"
        case categories
    }
}

struct NewsResponse: Decodable {
    let data: [NewsItem]
    
    enum CodingKeys: String, CodingKey {
        case data = "Data"
    }
}
