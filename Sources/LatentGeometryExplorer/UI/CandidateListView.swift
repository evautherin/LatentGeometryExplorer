import SwiftUI

public struct CandidateListView: View {
    public let candidates: [ProjectionCandidate]

    public init(candidates: [ProjectionCandidate]) {
        self.candidates = candidates
    }

    public var body: some View {
        Section("Alternative projections") {
            ForEach(candidates, id: \.concept.label) { candidate in
                VStack(alignment: .leading, spacing: 4) {
                    Text(candidate.concept.label)
                        .font(.headline)
                    Text(candidate.justification)
                    Text("Consistency: \(candidate.consistency.formatted(.number.precision(.fractionLength(2))))")
                        .font(.caption)
                }
            }
        }
    }
}
