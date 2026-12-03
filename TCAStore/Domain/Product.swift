//
//  Product.swift
//  TCAStore
//
//  Created by Marcos Ferreira on 12/2/26.
//

import Foundation

struct Product: Codable, Equatable, Identifiable, Sendable {
    let id: Int
    let title: String
    let description: String
    let price: Double
}

struct ProductsResponse: Decodable, Sendable {
    let products: [Product]
}
