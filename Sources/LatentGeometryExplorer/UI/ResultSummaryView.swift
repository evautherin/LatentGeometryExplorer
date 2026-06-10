import SwiftUI

public struct ResultSummaryView: View {
    public let result: LatentGeometryResult

    public init(result: LatentGeometryResult) {
        self.result = result
    }

    public var body: some View {
        DifferenceView(difference: result.difference)

        Section("Selected projection") {
            Text(result.selected.concept.label)
                .font(.headline)

            Text(result.selected.concept.description)
            Text(result.selected.justification)

            LabeledContent("Consistency") {
                Text(result.selected.consistency.formatted(.number.precision(.fractionLength(2))))
            }
        }

        CandidateListView(candidates: result.alternatives)

        Section("Explanation") {
            Text(result.explanation)
        }
    }
}
