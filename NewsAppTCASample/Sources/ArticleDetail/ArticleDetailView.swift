//
//  ArticleDetailView.swift
//  NewsAppTCASample
//
//  Created by L_0038 on 2025/11/18.
//

import SwiftUI
import ComposableArchitecture

struct ArticleDetailView: View {
    let store: StoreOf<ArticleDetailFeature>

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                if let urlString = store.article.urlToImage,
                   let url = URL(string: urlString) {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                                .frame(maxWidth: .infinity, minHeight: 180)
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(maxWidth: .infinity)
                                .frame(minHeight: 180)
                                .clipped()
                                .cornerRadius(12)

                        case .failure:
                            Image(systemName: "photo")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 80)
                                .foregroundColor(.secondary)
                                .frame(maxWidth: .infinity, minHeight: 180)

                        @unknown default:
                            EmptyView()
                        }
                    }
                    .padding(.bottom, 16)
                }
                Text(store.article.title)
                    .font(.title)
                    .bold()
                if let desc = store.article.description {
                    Text(desc)
                        .font(.body)
                }
                if let url = URL(string: store.article.url) {
                    Link(destination: url) {
                        HStack {
                            Text("記事の続きを読む")
                            Image(systemName: "arrow.up.right.square")
                        }
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.accentColor.opacity(0.1))
                        .cornerRadius(10)
                    }
                    .padding(.top, 8)
                }
                Spacer()
            }
            .padding()
        }
        .navigationTitle("記事詳細")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("閉じる") {
                    store.send(.closeButtonTapped)
                }
            }
        }
    }
}
