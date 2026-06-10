import Observation

@Observable
public final class LatentGeometryOrchestrator: @unchecked Sendable {
    public var mode: LatentGeometryMode

    public init(mode: LatentGeometryMode = .extractingDifference) {
        self.mode = mode
    }
}
