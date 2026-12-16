#if os(iOS)
import MHUI
import SwiftUI
import Testing
import UIKit

@MainActor
struct MHPresentationContinuityTests {
    @Observable
    final class Recorder {
        var phase = 0
        var drafts: [Int: [String: String]] = [:]
    }

    private struct Editor: View {
        @Environment(\.mhPresentation)
        private var presentation
        @State private var draft = ""

        let name: String
        let recorder: Recorder

        var body: some View {
            TextField(name, text: $draft)
                .onChange(of: presentation, initial: true) { _, _ in
                    if recorder.phase == 0 {
                        draft = name
                    }
                    recorder.drafts[recorder.phase, default: [:]][name] = draft
                }
        }
    }

    private struct Sample: View {
        let recorder: Recorder

        var body: some View {
            VStack {
                VStack {
                    Editor(name: "Stack", recorder: recorder)
                        .mhInputChrome()
                    LabeledContent("Name") {
                        Editor(name: "Name", recorder: recorder)
                    }
                    .labeledContentStyle(.mhKeyValue)
                }
                .mhSurfaceInset()
                .mhSurface()
                .mhScreen("Notes")
                Form {
                    MHContainerContent {
                        Section("Details") {
                            Editor(name: "Form", recorder: recorder)
                            LabeledContent("Title") {
                                Editor(name: "Title", recorder: recorder)
                            }
                        }
                    }
                }
                .mhFormChrome(.content)
                Form {
                    MHContainerContent {
                        Editor(name: "Settings", recorder: recorder)
                    }
                }
                .mhFormChrome(.native)
            }
            .mhTheme(.standard)
            .mhPresentation(recorder.phase == 1 ? .plain : .automatic)
        }
    }

    @Test
    func changing_presentation_preserves_stack_and_form_drafts() async throws {
        let recorder = Recorder()
        let host = UIHostingController(rootView: Sample(recorder: recorder))
        let window = UIWindow(frame: .init(x: 0, y: 0, width: 390, height: 1_000))
        window.rootViewController = host
        window.isHidden = false
        defer { window.isHidden = true }

        let names = ["Stack", "Name", "Form", "Title", "Settings"]
        let expected = Dictionary(uniqueKeysWithValues: names.map { ($0, $0) })
        for phase in 0...2 {
            recorder.phase = phase
            for _ in 0..<40 {
                host.view.layoutIfNeeded()
                if recorder.drafts[phase]?.count == expected.count {
                    break
                }
                try await Task.sleep(for: .milliseconds(25))
            }
            #expect(recorder.drafts[phase] == expected)
        }
    }
}
#endif
