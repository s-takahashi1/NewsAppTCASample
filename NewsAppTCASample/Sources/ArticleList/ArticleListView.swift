//
//  ArticleListView.swift
//  NewsAppTCASample
//
//  Created by L_0038 on 2025/11/03.
//

import ComposableArchitecture
import SwiftUI

struct ArticleListView: View {
    @Bindable var store: StoreOf<ArticleListFeature>

    var body: some View {
        List {
            ForEach(store.articles) { article in
                Button {
                    store.send(.articleTapped(article))
                } label: {
                    VStack(alignment: .leading) {
                        Text(article.title).font(.headline)
                        Text(article.description ?? "").font(.subheadline).foregroundStyle(.secondary)
                    }
                }
                .buttonStyle(.plain)
            }
        }
        .overlay {
            if store.isLoading {
                ProgressView("読み込み中")
            }
        }
        .navigationTitle("ヘッドライン")
        .onAppear {
            store.send(.onAppear)
        }
        .alert($store.scope(state: \.alert, action: \.alert))
        .sheet(
            item: $store.scope(state: \.destination?.detail, action: \.destination.detail)
        ) { detailStore in
            NavigationStack {
                ArticleDetailView(store: detailStore)
            }
        }
    }
}
