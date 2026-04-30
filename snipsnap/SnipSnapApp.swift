import SwiftUI

@main
struct SnipSnapApp: App {
    @State private var model = AppModel()

    var body: some Scene {
        MenuBarExtra {
            MenuContentView()
                .environment(model)
        } label: {
            Image(systemName: "record.circle")
        }
        .menuBarExtraStyle(.window)
    }
}
