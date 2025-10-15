import SwiftUI
import AppKit
import Combine

final class AppState: ObservableObject {
    static let shared = AppState()
    private init() {}

    weak var hostWindow: NSWindow?
    @Published var isVisible: Bool = true

    func toggleWindowVisibility() {
        guard let w = hostWindow else {
            print("[AppState] No window reference")
            return
        }

        if isVisible {
            print("[AppState] Hiding window")
            w.orderOut(nil)
        } else {
            print("[AppState] Showing window")
            w.makeKeyAndOrderFront(nil)
            NSApp.activate(ignoringOtherApps: true)
        }
        isVisible.toggle()
    }
}
