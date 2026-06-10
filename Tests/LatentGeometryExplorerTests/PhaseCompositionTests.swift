import Testing
@testable import LatentGeometryExplorer

@Suite("Phase composition tests")
struct PhaseCompositionTests {
    @Test("Orchestrator starts in extraction mode")
    func orchestratorStartsInExtractionMode() {
        let orchestrator = LatentGeometryOrchestrator()
        #expect(orchestrator.mode == .extractingDifference)
    }

    @Test("Orchestrator can transition across all semantic phases")
    func orchestratorTransitionsAcrossPhases() {
        let orchestrator = LatentGeometryOrchestrator()

        orchestrator.mode = .translating
        #expect(orchestrator.mode == .translating)

        orchestrator.mode = .critiquing
        #expect(orchestrator.mode == .critiquing)

        orchestrator.mode = .refining
        #expect(orchestrator.mode == .refining)

        orchestrator.mode = .narrating
        #expect(orchestrator.mode == .narrating)
    }
}
