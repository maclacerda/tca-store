//
//  ProductDetailsFeature.swift
//  TCAStore
//
//  Created by Marcos Ferreira on 12/2/26.
//

import ComposableArchitecture

@Reducer
struct ProductDetailsFeature {
    @ObservableState
    struct State: Equatable {
        let product: Product
    }

    enum Action: Equatable {
        case closeButtonTapped
    }

    @Dependency(\.dismiss)
    var dismiss

    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .closeButtonTapped:
                return .run { _ in
                    await dismiss()
                }
            }
        }
    }
}
