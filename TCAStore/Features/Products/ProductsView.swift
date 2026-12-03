//
//  ProductsView.swift
//  TCAStore
//
//  Created by Marcos Ferreira on 12/2/26.
//

import ComposableArchitecture
import SwiftUI

struct ProductsView: View {
    @Bindable
    var store: StoreOf<ProductsFeature>

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Products")
                .toolbar {
                    Button {
                        store.send(.refreshButtonTapped)
                    } label: {
                        Image(systemName: "arrow.clockwise")
                    }
                }
                .task {
                    await store.send(.onAppear).finish()
                }
                .sheet(
                    item: $store.scope(
                        \.details,
                         action: \.details
                    )
                ) { detailsStore in
                    ProductDetailsView(
                        store: detailsStore
                    )
                }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch store.phase {
        case .idle:
            Button("Load Products") {
                store.send(.refreshButtonTapped)
            }

        case .loading:
            VStack(spacing: 16) {
                ProgressView("Loading...")

                Button("Cancel") {
                    store.send(.cancelButtonTapped)
                }
            }

        case .success(let products):
            List(products) { product in
                VStack(
                    alignment: .leading,
                    spacing: 8
                ) {
                    Button {
                        store.send(.productTapped(product))
                    } label: {
                        Text(product.title)
                            .font(.headline)
                    }

                    Text(
                        product.price,
                        format: .currency(code: "USD")
                    )
                    .foregroundStyle(.secondary)
                }
            }

        case .failure(let error):
            ContentUnavailableView {
                Label(
                    "Something went wrong",
                    systemImage: "exclamationmark.triangle"
                )
            } description: {
                Text(error)
            } actions: {
                Button("Try again") {
                    store.send(.refreshButtonTapped)
                }
            }
        }
    }
}
