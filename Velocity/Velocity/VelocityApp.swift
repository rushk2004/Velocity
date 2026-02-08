import SwiftUI

@main
struct VelocityApp: App {
    @StateObject private var viewModel = LauncherViewModel()

    var body: some Scene {
        MenuBarExtra {
            ContentView(viewModel: viewModel)
        } label: {
            // Using a simple SF Symbol
            Image(systemName: "bolt.fill")
        }
        .menuBarExtraStyle(.window)
    }
}
