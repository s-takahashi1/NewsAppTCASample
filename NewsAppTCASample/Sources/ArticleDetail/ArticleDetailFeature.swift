//
//  ArticleDetailFeature.swift
//  NewsAppTCASample
//
//  Created by L_0038 on 2025/11/18.
//

import ComposableArchitecture

@Reducer
struct ArticleDetailFeature {

    @ObservableState
    struct State: Equatable {
        var article: Article
    }

    enum Action {
        case closeButtonTapped
    }

    @Dependency(\.dismiss) var dismiss

    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .closeButtonTapped:
                return .run { _ in await dismiss() }
            }
        }
    }
}
