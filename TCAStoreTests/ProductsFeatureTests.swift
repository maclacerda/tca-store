//
//  ProductsFeatureTests.swift
//  TCAStore
//
//  Created by Marcos Ferreira on 12/2/26.
//

import ComposableArchitecture
import Foundation
import Testing

@testable import TCAStore

@MainActor
struct ProductsFeatureTests {
    @Test
    func loadProductsSucessfully() async {
        let products: [Product] = [
            .init(
                id: 1,
                title: "iPhone",
                description: "Smartphone",
                price: 999
            )
        ]

        let store = TestStore(
            initialState: ProductsFeature.State()
        ) {
                ProductsFeature()
        } withDependencies: {
            $0.productClient.fetchProducts = {
                return products
            }
        }

        await store.send(.onAppear) {
            $0.phase = .loading
        }

        await store.receive(.productsLoaded(products)) {
            $0.phase = .success(products)
        }
    }

    @Test
    func loadProductsWithError() async {
        let error = URLError(.notConnectedToInternet)
        let message = error.localizedDescription

        let store = TestStore(
            initialState: ProductsFeature.State()
        ) {
            ProductsFeature()
        } withDependencies: {
            $0.productClient.fetchProducts = {
                throw URLError(.notConnectedToInternet)
            }
        }

        await store.send(.onAppear) {
            $0.phase = .loading
        }

        await store.receive(.productsFailed(message)) {
            $0.phase = .failure(message)
        }
    }
}
