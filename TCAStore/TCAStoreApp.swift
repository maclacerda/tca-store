import SwiftUI
import ComposableArchitecture

@main
struct TCAStoreApp: App {
    var body: some Scene {
        WindowGroup {
            CounterView(
                store: Store(
                    initialState: CounterFeature.State()
                ) {
                    CounterFeature()
                }
            )
        }
    }
}
