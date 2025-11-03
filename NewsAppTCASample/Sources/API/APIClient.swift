//
//  APIClient.swift
//  NewsAppTCASample
//
//  Created by L_0038 on 2025/11/03.
//

import Foundation
import ComposableArchitecture

@DependencyClient
struct NewsAPIClient {
    var fetchTopHeadlines: @Sendable () async throws -> [Article]
}

extension NewsAPIClient: DependencyKey {
    static let liveValue = Self(
            fetchTopHeadlines: {
                let apiKey = ""
                let url = URL(string: "https://newsapi.org/v2/top-headlines?country=us&apiKey=\(apiKey)")!
                let (data, _) = try await URLSession.shared.data(from: url)
                let response = try JSONDecoder().decode(NewsResponse.self, from: data)
                return response.articles
            }
        )

    // プレビューやテストで使うモックデータ
    static var mockArticles: [Article] {
        [
            Article(
                id: "1",
                title: "Sample News 1",
                description: "This is a sample news article for testing.",
                url: "https://example.com/1",
                urlToImage: nil,
                publishedAt: "2025-11-03T10:00:00Z"
            ),
            Article(
                id: "2",
                title: "Sample News 2",
                description: "Another sample article.",
                url: "https://example.com/2",
                urlToImage: nil,
                publishedAt: "2025-11-03T11:00:00Z"
            )
        ]
    }

    // プレビューで即座に表示するため
    static var previewValue: Self {
        Self(fetchTopHeadlines: { mockArticles })
    }
}

// Reducer内で @Dependency(\.newsAPIClient) で呼び出せるようにする
extension DependencyValues {
    var newsAPIClient: NewsAPIClient {
        get { self[NewsAPIClient.self] }
        set { self[NewsAPIClient.self] = newValue }
    }
}

