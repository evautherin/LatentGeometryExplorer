import Foundation
import FoundationModels

public enum LatentGeometryError: Error, LocalizedError {
    case modelUnavailable(String)

    public var errorDescription: String? {
        switch self {
        case .modelUnavailable(let reason):
            reason
        }
    }
}

public final class LatentGeometryEngine {
    private let modelProvider: LatentGeometryModelProvider
    private let orchestrator: LatentGeometryOrchestrator

    public init(modelProvider: LatentGeometryModelProvider = .onDevice) throws {
        self.modelProvider = modelProvider

        let orchestrator = LatentGeometryOrchestrator()
        self.orchestrator = orchestrator
    }

    public func explore(
        source: SemanticPair,
        target: Concept
    ) async throws -> LatentGeometryResult {
        try modelProvider.checkAvailability()

        orchestrator.mode = .extractingDifference
        let differenceSession = makeSession()

        let differenceResponse = try await differenceSession.respond(
            to: """
            Extract the latent semantic difference in this source arrow.

            A:
            \(source.from.label)
            \(source.from.description)

            B:
            \(source.to.label)
            \(source.to.description)
            """,
            generating: LatentDifference.self,
            contextOptions: ContextOptions(includeSchemaInPrompt: false)
        )

        let difference = differenceResponse.content

        orchestrator.mode = .translating
        let candidatesSession = makeSession()

        let candidatesResponse = try await candidatesSession.respond(
            to: """
            Apply the extracted latent difference to the target concept.

            Target C:
            \(target.label)
            \(target.description)

            Latent difference:
            Invariants: \(difference.invariants)
            Additions: \(difference.additions)
            Removals: \(difference.removals)
            Dominant axis: \(difference.dominantAxis)

            Generate 3 to 5 projection candidates.
            """,
            generating: [ProjectionCandidate].self,
            contextOptions: ContextOptions(includeSchemaInPrompt: false)
        )

        let candidates = candidatesResponse.content

        orchestrator.mode = .critiquing
        let critiquesSession = makeSession()

        let critiquesResponse = try await critiquesSession.respond(
            to: """
            Critique each candidate.

            Source arrow:
            \(source.from.label) -> \(source.to.label)

            Target:
            \(target.label)

            Candidates:
            \(candidates)
            """,
            generating: [ProjectionCritique].self,
            contextOptions: ContextOptions(includeSchemaInPrompt: false)
        )

        let critiques = critiquesResponse.content

        orchestrator.mode = .refining
        let selectedSession = makeSession()

        let selectedResponse = try await selectedSession.respond(
            to: """
            Refine the candidates using the critiques.

            Difference:
            \(difference)

            Candidates:
            \(candidates)

            Critiques:
            \(critiques)

            Return the single strongest projection.
            """,
            generating: ProjectionCandidate.self,
            contextOptions: ContextOptions(includeSchemaInPrompt: false)
        )

        let selected = selectedResponse.content

        orchestrator.mode = .narrating

        let alternatives = candidates.filter { $0.concept.label != selected.concept.label }
        let resultSession = makeSession()
        let resultResponse = try await resultSession.respond(
            to: """
            Produce the final latent geometry result.

            Difference:
            \(difference)

            Selected projection:
            \(selected)

            Alternatives:
            \(alternatives)
            """,
            generating: LatentGeometryResult.self,
            contextOptions: ContextOptions(includeSchemaInPrompt: false)
        )

        return resultResponse.content
    }

    private func makeSession() -> LanguageModelSession {
        let profile = LatentGeometryProfile(
            orchestrator: orchestrator,
            modelProvider: modelProvider
        )
        return LanguageModelSession(profile: profile)
    }

}
