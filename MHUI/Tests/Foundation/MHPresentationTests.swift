@testable import MHUI
import SwiftUI
import Testing

struct MHPresentationTests {
    @Test
    func local_themes_do_not_reset_the_presentation() {
        var environment = EnvironmentValues()
        #expect(environment.mhPresentation == .automatic)
        environment.mhPresentation = .plain
        environment.mhTheme = .standard
        #expect(environment.mhPresentation == .plain)
        #expect(environment.mhTheme == .standard)
    }

    @Test
    func plain_prefers_native_lists_and_preserves_explicit_native_choices() {
        #expect(MHPresentation.automatic.listStyle(for: .content) == .content)
        #expect(MHPresentation.automatic.listStyle(for: .native) == .native)
        #expect(MHPresentation.plain.listStyle(for: .content) == .native)
        #expect(MHPresentation.plain.listStyle(for: .native) == .native)
    }

    @Test
    func plain_reduces_editorial_emphasis_without_flattening_all_text() {
        for role in MHTextRole.allCases {
            #expect(MHPresentation.automatic.textRole(for: role) == role)
            switch role {
            case .summaryTitle:
                #expect(MHPresentation.plain.textRole(for: role) == .bodyStrong)
            case .sectionTitle:
                #expect(MHPresentation.plain.textRole(for: role) == .metadata)
            default:
                #expect(MHPresentation.plain.textRole(for: role) == role)
            }
        }
    }

    @Test(arguments: MHButtonRole.allCases)
    func plain_actions_keep_semantic_feedback_and_touch_targets(_ role: MHButtonRole) {
        let theme = MHTheme.standard
        let style = theme.resolvedActionButtonStyle(
            for: role,
            context: .init(),
            glassPolicy: .enabled,
            reduceTransparency: false,
            presentation: .plain
        )
        #expect(style.backgroundStyle == nil)
        #expect(style.foregroundRole == (role == .destructive ? .destructive : .accent))
        #expect(style.textRole == (role == .primary ? .bodyStrong : .body))
        #expect(style.minimumHeight == theme.layout.control.minimumTouchTarget)
        #expect(style.disabledOpacity < 1)
        #expect(style.pressedOpacity < 1)
    }
}
