//
//  CounterView.swift
//  TCAStore
//
//  Created by Marcos Ferreira on 12/2/26.
//

import ComposableArchitecture
import SwiftUI

struct CounterView: View {
    let store: StoreOf<CounterFeature>

    var body: some View {
        VStack(spacing: 24) {
            Text("\(store.count)")
                .font(.largeTitle)

            HStack(spacing: 32) {
                Button("-") {
                    store.send(.decrementButtonTapped)
                }

                Button("+") {
                    store.send(.incrementButtonTapped)
                }
            }
            .buttonStyle(.borderedProminent)

            Button("Reset") {
                store.send(.resetButtonTapped)
            }
        }
        .padding()
    }
}

#Preview {
    CounterView(
        store: Store(
            initialState: CounterFeature.State()
        ) {
            CounterFeature()
        }
    )
}
