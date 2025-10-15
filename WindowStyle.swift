import AppKit

/// Helper to style an NSWindow: borderless, floating, rounded corners
struct WindowStyle {
    static func apply(to window: NSWindow, cornerRadius: CGFloat = 20) {
        // Remove all default window decorations
        window.styleMask.remove(.titled)
        window.styleMask.remove(.closable)
        window.styleMask.remove(.miniaturizable)
        window.styleMask.remove(.resizable)

        // Make background transparent
        window.isOpaque = false
        window.backgroundColor = .clear
        window.hasShadow = true
        window.isMovableByWindowBackground = true

        // Float above other windows
        window.level = .floating

        // Layer-backed content for rounding
        window.contentView?.wantsLayer = true
        window.contentView?.layer?.cornerRadius = cornerRadius
        window.contentView?.layer?.masksToBounds = true
    }
}
