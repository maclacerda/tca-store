//
//  CounterFeature.swift
//  TCAStore
//
//  Created by Marcos Ferreira on 12/2/26.
//

import ComposableArchitecture

@Reducer
struct CounterFeature {

    @ObservableState
    struct State: Equatable {
        var count = 0
    }

    enum Action: Equatable {
        case incrementButtonTapped
        case decrementButtonTapped
        case resetButtonTapped
    }

    var body: some ReducerOf<Self> {
        Reduce { state, action in
            switch action {
            case .incrementButtonTapped:
                state.count += 1

                return .none

            case .decrementButtonTapped:
                state.count -= 1

                return .none

            case .resetButtonTapped:
                state.count = 0

                return .none
            }
        }
    }
}
