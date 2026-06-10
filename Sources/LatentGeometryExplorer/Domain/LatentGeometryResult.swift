import Foundation
import FoundationModels

@Generable(description: "The final result of a latent geometry exploration.")
public struct LatentGeometryResult: Sendable, Equatable {
    @Guide(description: "The extracted latent semantic difference.")
    public var difference: LatentDifference

    @Guide(description: "The final selected projection.")
    public var selected: ProjectionCandidate

    @Guide(description: "Alternative projection candidates.")
    public var alternatives: [ProjectionCandidate]

    @Guide(description: "A concise explanation of the semantic geometry.")
    public var explanation: String

    public init(
        difference: LatentDifference,
        selected: ProjectionCandidate,
        alternatives: [ProjectionCandidate],
        explanation: String
    ) {
        self.difference = difference
        self.selected = selected
        self.alternatives = alternatives
        self.explanation = explanation
    }
}
