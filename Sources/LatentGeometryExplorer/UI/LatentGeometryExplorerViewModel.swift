import Foundation
import Observation

@Observable
public final class LatentGeometryExplorerViewModel {
    public typealias ExploreAction = (
        SemanticPair,
        Concept,
        LatentGeometryModelProvider
    ) async throws -> LatentGeometryResult

    public var sourceA = "horse"
    public var sourceB = "unicorn"
    public var target = "pumpkin"
    public var modelProvider: LatentGeometryModelProvider = .onDevice

    public var sourceADescription = "An ordinary living animal used for riding and transport."
    public var sourceBDescription = "A mythical horse-like creature with magical purity and a horn."
    public var targetDescription = "A round orange squash from the Cinderella story, ready to be transformed into a magical vehicle."

    public var result: LatentGeometryResult?
    public var errorMessage: String?
    public var isRunning = false

    private let exploreAction: ExploreAction

    public init(exploreAction: @escaping ExploreAction = LatentGeometryExplorerViewModel.liveExplore) {
        self.exploreAction = exploreAction
    }

    @MainActor
    public func explore() async {
        isRunning = true
        errorMessage = nil
        defer { isRunning = false }

        do {
            let source = SemanticPair(
                from: Concept(label: sourceA, description: sourceADescription),
                to: Concept(label: sourceB, description: sourceBDescription)
            )

            let targetConcept = Concept(
                label: target,
                description: targetDescription
            )

            result = try await exploreAction(source, targetConcept, modelProvider)
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    public static func liveExplore(
        source: SemanticPair,
        target: Concept,
        modelProvider: LatentGeometryModelProvider
    ) async throws -> LatentGeometryResult {
        let engine = try LatentGeometryEngine(modelProvider: modelProvider)
        return try await engine.explore(source: source, target: target)
    }
}
