import MHUI
import SwiftUI

/// The single app-like entry point for reviewing MHUI as an adopting application.
public struct MHUIDesignReviewRoot: View {
    @State private var usesPlainPresentation = false

    public var body: some View {
        TabView {
            NavigationStack {
                MHUIComposedScreenSample()
            }
            .tabItem {
                Label("Composition", systemImage: "rectangle.3.group")
            }

            NavigationStack {
                MHUIDesignReviewIndex()
            }
            .tabItem {
                Label("States", systemImage: "square.grid.2x2")
            }

            NavigationStack {
                MHUIContentContainerSample()
            }
            .tabItem {
                Label("Content List", systemImage: "books.vertical")
            }

            MHUINativeContainerSample()
                .tabItem {
                    Label("Form", systemImage: "list.bullet.rectangle")
                }
        }
        .safeAreaInset(edge: .top) {
            Toggle("Plain presentation", isOn: $usesPlainPresentation)
                .padding(.horizontal)
                .padding(.vertical, MHDesignMetrics.standard.spacing.inline)
                .background(.bar)
        }
        .mhTheme(MHUIAdoptionSampleTheme.standard)
        .mhPresentation(usesPlainPresentation ? .plain : .automatic)
    }

    public init() {
        // Uses the sample's fixed review content.
    }
}
