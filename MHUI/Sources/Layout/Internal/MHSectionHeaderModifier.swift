import SwiftUI

struct MHSectionHeaderModifier: ViewModifier {
    @Environment(\.mhPresentation)
    private var presentation
    @Environment(\.mhUsesFormSurface)
    private var usesFormSurface
    @Environment(\.mhTheme)
    private var theme
    @Environment(\.mhContainerStyle)
    private var containerStyle
    @Environment(\.mhAdaptiveLayoutContext)
    private var adaptiveLayoutContext

    func body(content: Content) -> some View {
        #if os(macOS)
        let rowInsets: EdgeInsets? = nil
        #else
        let inset = usesFormSurface
            ? 0
            : theme.resolvedRowChromeStyle(for: adaptiveLayoutContext).horizontalInset

        let rowInsets: EdgeInsets? = containerStyle == .content && presentation == .automatic
            ? .init(top: 0, leading: inset, bottom: 0, trailing: inset)
            : nil
        #endif

        let addsSpacing = presentation == .automatic && containerStyle != nil
        content
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, addsSpacing && usesFormSurface ? theme.spacing.control : 0)
            .padding(.bottom, addsSpacing ? theme.spacing.inline : 0)
            .textCase(nil)
            .listRowInsets(rowInsets)
    }
}
