//
//  DashboardFeature.swift
//  TCAStore
//
//  Created by Marcos Ferreira on 12/3/26.
//

import ComposableArchitecture

@Reducer
struct DashboardFeature {
    @ObservableState
    struct State: Equatable {
        var firstCounter = CounterFeature.State()
        var secondCounter = CounterFeature.State()
    }

    enum Action: Equatable {
        case firstCounter(CounterFeature.Action)
        case secondCounter(CounterFeature.Action)
    }

    var body: some ReducerOf<Self> {
        Scope(
            state: \.firstCounter,
            action: \.firstCounter
        ) {
            CounterFeature()
        }

        Scope(
            state: \.secondCounter,
            action: \.secondCounter
        ) {
            CounterFeature()
        }
    }
}
