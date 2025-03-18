import SwiftUI

@main
struct SylandoApp: App {
    @EnvironmentObject private var shirtsViewModel: ShirtsViewModel
    var body: some Scene {
        WindowGroup {
            NavigatorView()
                .environmentObject(shirtsViewModel)
        }
    }
}
