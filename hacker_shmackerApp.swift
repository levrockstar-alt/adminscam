import SwiftUI


@main
struct InvisibleWindowApp: App {
    @StateObject private var appState = AppState.shared

    let cornerRadius: CGFloat = 20
    let minWindowSize = NSSize(width: 160, height: 120)
    let maxWindowSize = NSSize(width: 800, height: 600)
    

    var body: some Scene {
        WindowGroup {
            ContentView()
                .background(WindowAccessor { window in
                    guard let window = window else { return }

                    window.isOpaque = false
                    window.backgroundColor = .clear
                    window.hasShadow = true
                    window.isMovableByWindowBackground = true

                    // Resizable first, then remove title bar/buttons
                    window.styleMask.insert(.resizable)
                    window.styleMask.remove(.titled)
                    window.styleMask.remove(.closable)
                    window.styleMask.remove(.miniaturizable)

                    // Set min/max sizes
                    window.minSize = minWindowSize
                    window.maxSize = maxWindowSize

                    window.level = .floating

                    // Rounded corners
                    window.contentView?.wantsLayer = true
                    window.contentView?.layer?.cornerRadius = cornerRadius
                    window.contentView?.layer?.masksToBounds = true

                    AppState.shared.hostWindow = window
                })
        }
        .commands {
            CommandMenu("Window") {
                Button("Toggle Input Window") {
                    AppState.shared.toggleWindowVisibility()
                }
                .keyboardShortcut("I", modifiers: [.command, .shift])
            }
        }
    }
}
