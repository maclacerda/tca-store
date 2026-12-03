//
//  ProductClient.swift
//  TCAStore
//
//  Created by Marcos Ferreira on 12/2/26.
//

import Foundation
import ComposableArchitecture

struct ProductClient: Sendable {
    var fetchProducts: @Sendable () async throws -> [Product]
}

extension ProductClient: DependencyKey {
    static let liveValue = Self(
        fetchProducts: {
            guard let url = URL(string: "https://dummyjson.com/products") else {
                return []
            }

            let (data, response) = try await URLSession.shared.data(
                from: url
            )

            guard let response = response as? HTTPURLResponse,
                  (200...299).contains(response.statusCode) else {
                throw URLError(.badServerResponse)
            }

            let result = try JSONDecoder().decode(
                ProductsResponse.self,
                from: data
            )

            return result.products
        }
    )

    static let testValue = Self(
        fetchProducts: {
            throw URLError(.unsupportedURL)
        }
    )

    static let previewValue = Self(
        fetchProducts: {
            return [
                .init(
                    id: 1,
                    title: "iPhone",
                    description: "Smartphone",
                    price: 999
                )
            ]
        }
    )
}

extension DependencyValues {
    var productClient: ProductClient {
        get {
            return self[ProductClient.self]
        }

        set {
            self[ProductClient.self] = newValue
        }
    }
}
