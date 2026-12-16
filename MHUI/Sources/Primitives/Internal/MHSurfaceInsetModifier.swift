import SwiftUI

struct MHSurfaceInsetModifier: ViewModifier {
    @Environment(\.mhPresentation)
    private var presentation
    @Environment(\.mhTheme)
    private var theme
    @Environment(\.mhAdaptiveLayoutContext)
    private var adaptiveLayoutContext

    func body(content: Content) -> some View {
        let style = theme.resolvedSurfaceInsetStyle(for: adaptiveLayoutContext)

        content
            .padding(.horizontal, presentation == .plain ? theme.spacing.control : style.horizontal)
            .padding(.vertical, presentation == .plain ? theme.spacing.inline : style.vertical)
    }
}
