import SwiftUI

/// Controls how much decoration MHUI adds to a view hierarchy.
public enum MHPresentation: Sendable, Equatable {
    /// Honors each screen's composition and component styles.
    case automatic

    /// Prefers themed native containers and quieter stack content.
    /// Retains the app's layout, theme colors, controls, and semantic feedback.
    case plain
}

public extension EnvironmentValues {
    /// The presentation preference inherited independently of local themes.
    @Entry var mhPresentation: MHPresentation = .automatic
}

public extension View {
    /// Sets the MHUI presentation for this subtree. Hosts own preference storage.
    ///
    /// Changing the system list style can recreate list rows. Keep selection,
    /// navigation paths, and drafts that must survive in the enclosing screen.
    func mhPresentation(_ presentation: MHPresentation) -> some View {
        environment(\.mhPresentation, presentation)
    }
}
