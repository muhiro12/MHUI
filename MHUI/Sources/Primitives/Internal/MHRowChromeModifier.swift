import SwiftUI

struct MHRowChromeModifier: ViewModifier {
    @Environment(\.mhPresentation)
    private var presentation
    @Environment(\.mhTheme)
    private var theme
    @Environment(\.mhContainerStyle)
    private var containerStyle

    let style: MHResolvedRowChromeStyle
    let scope: MHRowChromeScope

    private var usesNativeInsets: Bool {
        presentation == .plain && scope == .standalone && containerStyle != nil
    }

    private var verticalPadding: CGFloat {
        guard presentation == .plain else {
            return style.verticalPadding
        }

        return usesNativeInsets ? 0 : theme.spacing.inline
    }

    private var rowInsets: EdgeInsets? {
        #if os(macOS)
        nil
        #else
        usesNativeInsets ? nil : .init(
            top: 0,
            leading: style.horizontalInset,
            bottom: 0,
            trailing: style.horizontalInset
        )
        #endif
    }

    func body(content: Content) -> some View {
        if scope == .grouped {
            content
        } else {
            content
                .padding(.vertical, verticalPadding)
                .frame(
                    maxWidth: .infinity,
                    minHeight: usesNativeInsets ? nil : style.minimumHeight,
                    alignment: .leading
                )
                .contentShape(.rect)
                .listRowInsets(rowInsets)
        }
    }
}
