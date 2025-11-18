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
                ProgressView("読み込み中...")
            }
        }
        .navigationTitle("ヘッドライン")
        .onAppear {
            store.send(.onAppear)
        }
        .alert(
            "Error",
            isPresented: Binding(
                get: { store.errorMessage != nil },
                set: { if !$0 { store.send(.dismissError) } }
            )
        ) {
            Button("OK") {
                store.send(.dismissError)
            }
        } message: {
            if let error = store.errorMessage {
                Text(error)
            }
        }
        .sheet(
            item: $store.scope(state: \.destination?.detail, action: \.destination.detail)
        ) { detailStore in
            NavigationStack {
                ArticleDetailView(store: detailStore)
            }
        }
    }
}
