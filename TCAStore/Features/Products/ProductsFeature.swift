//
//  ProductsFeature.swift
//  TCAStore
//
//  Created by Marcos Ferreira on 12/2/26.
//

import ComposableArchitecture
import Foundation

@Reducer
struct ProductsFeature {
    @ObservableState
    struct State: Equatable {
        enum Phase: Equatable {
            case idle
            case loading
            case success([Product])
            case failure(String)
        }

        var phase: Phase = .idle

        @Presents
        var details: ProductDetailsFeature.State?
    }

    enum Action: Equatable {
        case onAppear
        case refreshButtonTapped
        case cancelButtonTapped
        case productsLoaded([Product])
        case productsFailed(String)
        case productTapped(Product)
        case details(PresentationAction<ProductDetailsFeature.Action>)
    }

    @Dependency(\.productClient)
    var productClient

    private enum CancelID {
        case loadProducts
    }

    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .onAppear:
                guard case .idle = state.phase else {
                    return .none
                }

                state.phase = .loading

                return loadProducts()

            case .refreshButtonTapped:
                state.phase = .loading
                return loadProducts()

            case .cancelButtonTapped:
                state.phase = .idle

                return .cancel(
                    id: CancelID.loadProducts
                )

            case .productsLoaded(let products):
                state.phase = .success(products)
                return .none

            case .productsFailed(let error):
                state.phase = .failure(error)
                return .none

            case .productTapped(let product):
                state.details = ProductDetailsFeature.State(
                    product: product
                )

                return .none

            case .details:
                return .none
            }
        }
        .ifLet(\.$details, action: \.details) {
            ProductDetailsFeature()
        }
    }

    // MARK: - Effects
    private func loadProducts() -> Effect<Action> {
        return .run { [productClient] send in
            do {
                let products = try await productClient.fetchProducts()

                try Task.checkCancellation()

                await send(.productsLoaded(products))
            } catch {
                guard !Task.isCancelled else {
                    return
                }

                await send(.productsFailed(error.localizedDescription))
            }
        }
        .cancellable(
            id: CancelID.loadProducts,
            cancelInFlight: true
        )
    }
}
