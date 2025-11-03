//
//  NewsAppTCASampleApp.swift
//  NewsAppTCASample
//
//  Created by L_0038 on 2025/11/03.
//

import SwiftUI
import ComposableArchitecture

@main
struct NewsAppTCASampleApp: App {
    var body: some Scene {
        WindowGroup {
            ArticleListView(
                store: Store(initialState: ArticleListFeature.State()) {
                    ArticleListFeature()._printChanges()
                }
            )
        }
    }
}
