import SwiftUI

@main
struct SylandoApp: App {
    @StateObject private var shirtsViewModel = ShirtsViewModel()
    @StateObject private var savedShirts = CartViewModel()
    var body: some Scene {
        WindowGroup {
            NavigatorView()
                .environmentObject(shirtsViewModel)
                .environmentObject(savedShirts)
        }
    }
}
