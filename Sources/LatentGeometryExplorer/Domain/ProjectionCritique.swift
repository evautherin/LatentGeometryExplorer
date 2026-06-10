import Foundation
import FoundationModels

@Generable(description: "A critique of a projection candidate.")
public struct ProjectionCritique: Sendable, Equatable {
    @Guide(description: "Whether the candidate preserves the source transformation.")
    public var preservesTransformation: Bool

    @Guide(description: "Weaknesses in the projected analogy.")
    public var weaknesses: [String]

    @Guide(description: "Corrections that would move the projection closer to the intended semantic displacement.")
    public var corrections: [String]

    @Guide(description: "Semantic distance from the intended transformation, between 0 and 1.")
    public var semanticDistance: Double

    public init(
        preservesTransformation: Bool,
        weaknesses: [String],
        corrections: [String],
        semanticDistance: Double
    ) {
        self.preservesTransformation = preservesTransformation
        self.weaknesses = weaknesses
        self.corrections = corrections
        self.semanticDistance = semanticDistance
    }
}
