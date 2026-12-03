//
//  CounterFeatureTests.swift
//  TCAStore
//
//  Created by Marcos Ferreira on 12/3/26.
//

import ComposableArchitecture
import Testing

@testable import TCAStore

@MainActor
struct CounterFeatureTests {
    @Test
    func incrementCounter() async {
        let store = TestStore(
            initialState: CounterFeature.State()
        ) {
            CounterFeature()
        }

        await store.send(.incrementButtonTapped) {
            $0.count = 1
        }
    }

    @Test
    func resetCounter() async {
        let store = TestStore(
            initialState: CounterFeature.State(count: 10)
        ) {
            CounterFeature()
        }

        await store.send(.resetButtonTapped) {
            $0.count = 0
        }
    }
}
