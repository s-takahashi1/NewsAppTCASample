//
//  Article.swift
//  NewsAppTCASample
//
//  Created by L_0038 on 2025/11/03.
//

import Foundation

struct Article: Equatable, Identifiable, Codable {
    let id: String
    let title: String
    let description: String?
    let url: String
    let urlToImage: String?
    let publishedAt: String

    enum CodingKeys: String, CodingKey {
        case id, title, description, url, urlToImage, publishedAt
    }
}

struct NewsResponse: Codable {
    let articles: [Article]
}
