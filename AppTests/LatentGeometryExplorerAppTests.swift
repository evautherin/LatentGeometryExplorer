import SwiftUI
import Testing
@testable import LatentGeometryExplorer

@Suite("App smoke tests", .serialized)
struct LatentGeometryExplorerAppTests {
    @Test("App entry creates a scene")
    @MainActor
    func appEntryCreatesScene() {
        let app = LatentGeometryExplorerApp()
        _ = app.body

        #expect(String(describing: type(of: app)) == "LatentGeometryExplorerApp")
    }

    @Test("Main explorer view can be constructed")
    @MainActor
    func mainExplorerViewCanBeConstructed() {
        let view = LatentGeometryExplorerView()

        #expect(String(describing: type(of: view)) == "LatentGeometryExplorerView")
    }

    @Test("Explore button action stores a generated result")
    @MainActor
    func exploreButtonActionStoresGeneratedResult() async {
        var capturedSource: SemanticPair?
        var capturedTarget: Concept?
        var capturedModelProvider: LatentGeometryModelProvider?

        let viewModel = LatentGeometryExplorerViewModel { source, target, modelProvider in
            capturedSource = source
            capturedTarget = target
            capturedModelProvider = modelProvider

            return LatentGeometryResult(
                difference: LatentDifference(
                    invariants: ["transport identity"],
                    additions: ["mythic aura"],
                    removals: ["ordinary realism"],
                    dominantAxis: "mythicization"
                ),
                selected: ProjectionCandidate(
                    concept: Concept(
                        label: "Cinderella carriage",
                        description: "A magical coach transformed from a pumpkin while preserving its fairy-tale identity."
                    ),
                    justification: "It applies mythicization to the pumpkin from Cinderella.",
                    consistency: 0.92
                ),
                alternatives: [],
                explanation: "horse to unicorn maps pumpkin to Cinderella carriage."
            )
        }

        _ = LatentGeometryExplorerView(viewModel: viewModel)

        await viewModel.explore()

        #expect(capturedSource?.from.label == "horse")
        #expect(capturedSource?.to.label == "unicorn")
        #expect(capturedTarget?.label == "pumpkin")
        #expect(capturedModelProvider == .onDevice)
        #expect(viewModel.result?.selected.concept.label == "Cinderella carriage")
        #expect(viewModel.errorMessage == nil)
        #expect(viewModel.isRunning == false)
    }

    @Test("Explore button action passes selected model provider")
    @MainActor
    func exploreButtonActionPassesSelectedModelProvider() async {
        var capturedModelProvider: LatentGeometryModelProvider?

        let viewModel = LatentGeometryExplorerViewModel { _, _, modelProvider in
            capturedModelProvider = modelProvider

            return LatentGeometryResult(
                difference: LatentDifference(
                    invariants: [],
                    additions: [],
                    removals: [],
                    dominantAxis: "test axis"
                ),
                selected: ProjectionCandidate(
                    concept: Concept(label: "test projection", description: "A test projection."),
                    justification: "Selected for test.",
                    consistency: 1
                ),
                alternatives: [],
                explanation: "Test explanation."
            )
        }

        viewModel.modelProvider = .personalCloudCompute
        await viewModel.explore()

        #expect(capturedModelProvider == .personalCloudCompute)
        #expect(viewModel.result?.selected.concept.label == "test projection")
    }

    @Test("Explore button action can use real on-device Foundation Models")
    @MainActor
    func exploreButtonActionUsesRealOnDeviceFoundationModels() async {
        let viewModel = LatentGeometryExplorerViewModel()

        await viewModel.explore()

        #expect(viewModel.errorMessage == nil)
        #expect(viewModel.result != nil)
        #expect(viewModel.result?.selected.concept.label.isEmpty == false)
        #expect(viewModel.result?.difference.dominantAxis.isEmpty == false)
        #expect(viewModel.isRunning == false)
    }

    @Test(
        "Explore button action can use real Personal Cloud Compute",
        .disabled("Requires Apple's managed Private Cloud Compute capability to be approved and provisioned for the App ID.")
    )
    @MainActor
    func exploreButtonActionUsesRealPersonalCloudCompute() async {
        let viewModel = LatentGeometryExplorerViewModel()
        viewModel.modelProvider = .personalCloudCompute

        await viewModel.explore()

        #expect(viewModel.errorMessage == nil)
        #expect(viewModel.result != nil)
        #expect(viewModel.result?.selected.concept.label.isEmpty == false)
        #expect(viewModel.result?.difference.dominantAxis.isEmpty == false)
        #expect(viewModel.isRunning == false)
    }
}
