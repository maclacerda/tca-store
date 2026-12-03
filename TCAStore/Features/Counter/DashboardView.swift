//
//  DashboardView.swift
//  TCAStore
//
//  Created by Marcos Ferreira on 12/3/26.
//

import ComposableArchitecture
import SwiftUI

struct DashboardView: View {
    let store: StoreOf<DashboardFeature>

    var body: some View {
        VStack {
            CounterView(
                store: store.scope(
                    state: \.firstCounter,
                    action: \.firstCounter
                )
            )

            Divider()

            CounterView(
                store: store.scope(
                    state: \.secondCounter,
                    action: \.secondCounter
                )
            )
        }
    }
}

#Preview {
    DashboardView(
        store: Store(
            initialState: DashboardFeature.State()
        ) {
            DashboardFeature()
        }
    )
}
