import SwiftUI

struct MHListChromeModifier: ViewModifier {
    @Environment(\.mhPresentation)
    private var presentation

    let style: MHContainerStyle
    let background: MHContainerBackground?

    func body(content: Content) -> some View {
        let resolved = presentation.listStyle(for: style)

        Group {
            switch resolved {
            case .native:
                content
            case .content:
                content.listStyle(.plain)
            }
        }
        .mhTextAppearance(.themed)
        .modifier(MHContainerChromeModifier(
            style: resolved,
            background: background ?? (resolved == .native ? .themed : .native)
        ))
        .environment(\.mhUsesFormSurface, false)
    }
}

extension MHPresentation {
    func listStyle(for requested: MHContainerStyle) -> MHContainerStyle {
        self == .plain ? .native : requested
    }
}
