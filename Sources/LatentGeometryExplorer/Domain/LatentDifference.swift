import Foundation
import FoundationModels

@Generable(description: "A factorized latent semantic difference between two concepts.")
public struct LatentDifference: Sendable, Equatable {
    @Guide(description: "Traits preserved by the semantic transformation.")
    public var invariants: [String]

    @Guide(description: "Traits added or strengthened by the semantic transformation.")
    public var additions: [String]

    @Guide(description: "Traits removed or weakened by the semantic transformation.")
    public var removals: [String]

    @Guide(description: "The dominant semantic axis of the transformation.")
    public var dominantAxis: String

    public init(
        invariants: [String],
        additions: [String],
        removals: [String],
        dominantAxis: String
    ) {
        self.invariants = invariants
        self.additions = additions
        self.removals = removals
        self.dominantAxis = dominantAxis
    }
}
