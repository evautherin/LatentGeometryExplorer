import Foundation
import FoundationModels

@Generable(description: "A candidate concept obtained by applying a latent difference to a target concept.")
public struct ProjectionCandidate: Sendable, Equatable {
    @Guide(description: "The projected concept.")
    public var concept: Concept

    @Guide(description: "Why this candidate preserves the intended semantic transformation.")
    public var justification: String

    @Guide(description: "A semantic consistency score between 0 and 1.")
    public var consistency: Double

    public init(concept: Concept, justification: String, consistency: Double) {
        self.concept = concept
        self.justification = justification
        self.consistency = consistency
    }
}
