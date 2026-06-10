import Foundation
import FoundationModels

@Generable(description: "A concept represented in semantic space.")
public struct Concept: Sendable, Equatable {
    @Guide(description: "A compact human-readable label for the concept.")
    public var label: String

    @Guide(description: "A short semantic description of the concept.")
    public var description: String

    public init(label: String, description: String) {
        self.label = label
        self.description = description
    }
}
