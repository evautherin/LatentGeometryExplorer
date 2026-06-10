import Testing
@testable import LatentGeometryExplorer

@Suite("Semantic model tests")
struct SemanticModelTests {
    @Test("Concept stores label and description")
    func conceptStoresValues() {
        let concept = Concept(
            label: "horse",
            description: "An animal used for riding."
        )

        #expect(concept.label == "horse")
        #expect(concept.description == "An animal used for riding.")
    }

    @Test("Latent difference stores semantic factors")
    func latentDifferenceStoresFactors() {
        let difference = LatentDifference(
            invariants: ["transport identity"],
            additions: ["mythic aura"],
            removals: ["ordinary realism"],
            dominantAxis: "mythicization"
        )

        #expect(difference.dominantAxis == "mythicization")
        #expect(difference.invariants.contains("transport identity"))
    }
}
