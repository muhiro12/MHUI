import SwiftUI

private struct MHInputChromeModifier: ViewModifier {
    @Environment(\.mhPresentation)
    private var presentation
    @Environment(\.mhTheme)
    private var theme
    @Environment(\.colorScheme)
    private var colorScheme
    @Environment(\.colorSchemeContrast)
    private var colorSchemeContrast

    let state: MHFieldState

    func body(content: Content) -> some View {
        let style = theme.resolvedInputChromeStyle(
            for: state,
            increasedContrast: colorSchemeContrast == .increased
        )
        let shape = RoundedRectangle(
            cornerRadius: theme.cornerRadius.control,
            style: .continuous
        )

        content
            .scrollContentBackground(.hidden)
            .foregroundStyle(MHTextForegroundStyle(role: .primaryText))
            .padding(.horizontal, presentation == .plain ? theme.spacing.inline : style.horizontalPadding)
            .padding(.vertical, presentation == .plain ? theme.spacing.inline : style.verticalPadding)
            .frame(minHeight: style.minimumHeight)
            .background {
                MHSurfaceFill(
                    shape: shape,
                    style: style.backgroundStyle,
                    theme: theme,
                    colorScheme: colorScheme
                )
            }
            .overlay {
                shape
                    .stroke(
                        theme.resolvedColor(
                            for: style.backgroundStyle.borderRole,
                            in: colorScheme
                        )
                        .opacity(style.backgroundStyle.borderOpacity),
                        lineWidth: theme.divider.thickness
                    )
            }
            .animation(
                .easeOut(duration: theme.motion.quick),
                value: state
            )
    }
}

public extension View {
    /// Applies calm MHUI input chrome to detached text entry controls.
    ///
    /// Native `Form` containers already supply platform-appropriate field grouping.
    func mhInputChrome(
        state: MHFieldState = .normal
    ) -> some View {
        modifier(MHInputChromeModifier(state: state))
    }
}

// MARK: - Preview

#Preview("Input Chrome", traits: .sizeThatFitsLayout) {
    VStack(spacing: MHTheme.standard.spacing.content) {
        TextField("Name", text: .constant("Personal notes"))
            .mhInputChrome()
        TextField("Focused", text: .constant("Focused"))
            .mhInputChrome(state: .focused)
        #if os(watchOS)
        TextField("Validation message", text: .constant("Validation message"))
            .mhInputChrome(state: .invalid)
        #else
        TextEditor(text: .constant("Validation message owned by the app."))
            .frame(height: 120)
            .mhInputChrome(state: .invalid)
        #endif
    }
    .padding(MHTheme.standard.spacing.content)
    .background(MHCanvasBackground())
    .mhTheme(.standard)
}
