import SwiftUI
import ComposableArchitecture

@main
struct TCAStoreApp: App {
    var body: some Scene {
        WindowGroup {
            ProductsView(
                store: Store(
                    initialState: ProductsFeature.State()
                ) {
                    ProductsFeature()
                }
            )
        }
    }
}
