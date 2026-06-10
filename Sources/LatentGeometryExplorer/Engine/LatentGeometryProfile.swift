import FoundationModels

public struct LatentGeometryProfile: LanguageModelSession.DynamicProfile {
    public let orchestrator: LatentGeometryOrchestrator
    public let modelProvider: LatentGeometryModelProvider

    public init(
        orchestrator: LatentGeometryOrchestrator,
        modelProvider: LatentGeometryModelProvider = .onDevice
    ) {
        self.orchestrator = orchestrator
        self.modelProvider = modelProvider
    }

    public var body: some LanguageModelSession.DynamicProfile {
        switch orchestrator.mode {
        case .extractingDifference:
            makeProfile {
                Instructions("""
                You are the Difference Extractor.

                You receive a semantic arrow A -> B.
                Your only task is to extract the latent semantic displacement Delta(A,B).

                You must identify:
                - invariants,
                - additions,
                - removals,
                - one dominant semantic axis.

                You must not generate target projections.
                You must not critique candidates.
                """)
            }

        case .translating:
            makeProfile {
                Instructions("""
                You are the Latent Translator.

                You receive:
                - a target concept C,
                - a latent difference Delta(A,B).

                Your task is to apply Delta to C and generate several projected concepts C'.

                You may be imaginative, but each candidate must preserve the target identity.
                You must not critique candidates.
                You must not select the final result.
                """)
            }

        case .critiquing:
            makeProfile {
                Instructions("""
                You are the Geometric Critic.

                You compare the source arrow A -> B with target arrows C -> C'.

                Your task is to estimate whether each projected arrow preserves the same
                latent displacement as the source arrow.

                You must provide weaknesses, corrections, and a semantic distance.
                You must not generate new candidates unless a correction requires a local change.
                """)
            }

        case .refining:
            makeProfile {
                Instructions("""
                You are the Projection Refiner.

                You receive candidates and critiques.
                Your task is to move candidates closer to the intended semantic transformation manifold.

                Preserve the identity of the target concept.
                Select the strongest projection.
                Do not introduce unrelated concepts.
                """)
            }

        case .narrating:
            makeProfile {
                Instructions("""
                You are the Narrator.

                Your task is to explain the final semantic geometry to the user.

                Do not change the selected result.
                Do not invent new candidates.
                Explain:
                - the source transformation,
                - the dominant semantic axis,
                - why the selected projection fits,
                - why alternatives are weaker.
                """)
            }
        }
    }

    @LanguageModelSession.DynamicProfileBuilder
    private func makeProfile(
        @DynamicInstructionsBuilder instructions: () -> some DynamicInstructions
    ) -> some LanguageModelSession.DynamicProfile {
        switch modelProvider {
        case .onDevice:
            LanguageModelSession.Profile(instructions)
                .model(SystemLanguageModel.default)

        case .personalCloudCompute:
            LanguageModelSession.Profile(instructions)
                .model(PrivateCloudComputeLanguageModel())
        }
    }
}
