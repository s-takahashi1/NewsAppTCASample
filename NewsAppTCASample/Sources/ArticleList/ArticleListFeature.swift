//
//  ArticleListFeature.swift
//  NewsAppTCASample
//
//  Created by L_0038 on 2025/11/03.
//

import ComposableArchitecture

@Reducer
struct ArticleListFeature {

    // MARK: - State
    @ObservableState
    struct State: Equatable {
        var articles: [Article] = []
        var isLoading = false
        var errorMessage: String?

        @Presents var destination: Destination.State?
    }

    // MARK: - Action
    enum Action {
        case onAppear
        case articlesResponse(Result<[Article], Error>)
        case articleTapped(Article)
        case dismissError
        case destination(PresentationAction<Destination.Action>)
    }

    // MARK: - Dependencies
    @Dependency(\.newsAPIClient) var newsAPIClient

    // MARK: - Reducer
    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .onAppear:
                state.isLoading = true
                state.errorMessage = nil
                return .run { send in
                    await send(.articlesResponse(
                        Result { try await newsAPIClient.fetchTopHeadlines() }
                    ))
                }

            case .articlesResponse(.success(let articles)):
                state.isLoading = false
                state.articles = articles
                return .none

            case .articlesResponse(.failure(let error)):
                state.isLoading = false
                state.errorMessage = error.localizedDescription
                return .none

            case let .articleTapped(article):
                state.destination = .detail(.init(article: article))
                return .none

            case .dismissError:
                state.errorMessage = nil
                return .none

            case .destination:
                return .none
            }
        }
        .ifLet(\.$destination, action: \.destination)
    }
}

extension ArticleListFeature {
    @Reducer
    enum Destination {
        case detail(ArticleDetailFeature)
    }
}

extension ArticleListFeature.Destination.State: Equatable {}
