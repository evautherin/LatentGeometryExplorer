import Foundation
import FoundationModels

@Generable(description: "A semantic arrow from one concept to another.")
public struct SemanticPair: Sendable, Equatable {
    @Guide(description: "The origin concept of the semantic arrow.")
    public var from: Concept

    @Guide(description: "The destination concept of the semantic arrow.")
    public var to: Concept

    public init(from: Concept, to: Concept) {
        self.from = from
        self.to = to
    }
}
