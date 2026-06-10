import FoundationModels

public enum LatentGeometryModelProvider: String, CaseIterable, Identifiable, Sendable {
    case onDevice
    case personalCloudCompute

    public var id: Self { self }

    public var displayName: String {
        switch self {
        case .onDevice:
            "On-device"
        case .personalCloudCompute:
            "Personal Cloud Compute"
        }
    }

    public func checkAvailability() throws {
        switch self {
        case .onDevice:
            switch SystemLanguageModel.default.availability {
            case .available:
                return
            case .unavailable(let reason):
                throw LatentGeometryError.modelUnavailable(String(describing: reason))
            }

        case .personalCloudCompute:
            let model = PrivateCloudComputeLanguageModel()
            switch model.availability {
            case .available:
                return
            case .unavailable(let reason):
                throw LatentGeometryError.modelUnavailable(String(describing: reason))
            }
        }
    }
}
