import SwiftUI

public struct DifferenceView: View {
    public let difference: LatentDifference

    public init(difference: LatentDifference) {
        self.difference = difference
    }

    public var body: some View {
        Section("Dominant axis") {
            Text(difference.dominantAxis)
        }

        Section("Invariants") {
            ForEach(difference.invariants, id: \.self) { item in
                Text(item)
            }
        }

        Section("Additions") {
            ForEach(difference.additions, id: \.self) { item in
                Text(item)
            }
        }

        Section("Removals") {
            ForEach(difference.removals, id: \.self) { item in
                Text(item)
            }
        }
    }
}
