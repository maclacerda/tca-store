//
//  ProductDetailsView.swift
//  TCAStore
//
//  Created by Marcos Ferreira on 12/2/26.
//

import ComposableArchitecture
import SwiftUI

struct ProductDetailsView: View {
    let store: StoreOf<ProductDetailsFeature>

    var body: some View {
        VStack(
            alignment: .leading,
            spacing: 16
        ) {
            Text(store.product.title)
                .font(.largeTitle)

            Text(store.product.description)

            Text(
                store.product.price,
                format: .currency(
                    code: "USD"
                )
            )

            Button("Close") {
                store.send(.closeButtonTapped)
            }
        }
        .padding()
    }
}
