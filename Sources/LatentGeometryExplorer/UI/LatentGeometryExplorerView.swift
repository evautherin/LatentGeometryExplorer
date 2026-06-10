import SwiftUI

public struct LatentGeometryExplorerView: View {
    @State private var viewModel: LatentGeometryExplorerViewModel

    public init(viewModel: LatentGeometryExplorerViewModel = LatentGeometryExplorerViewModel()) {
        self.viewModel = viewModel
    }

    public var body: some View {
        NavigationStack {
            Form {
                Section("Source arrow") {
                    TextField("A", text: $viewModel.sourceA)
                    TextField("A description", text: $viewModel.sourceADescription, axis: .vertical)

                    TextField("B", text: $viewModel.sourceB)
                    TextField("B description", text: $viewModel.sourceBDescription, axis: .vertical)
                }

                Section("Target concept") {
                    TextField("C", text: $viewModel.target)
                    TextField("C description", text: $viewModel.targetDescription, axis: .vertical)
                }

                Section("Model") {
                    Picker("Model", selection: $viewModel.modelProvider) {
                        ForEach(LatentGeometryModelProvider.allCases) { provider in
                            Text(provider.displayName)
                                .tag(provider)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section {
                    Button(viewModel.isRunning ? "Exploring" : "Explore latent geometry") {
                        Task { await viewModel.explore() }
                    }
                    .disabled(viewModel.isRunning)
                }

                if let errorMessage = viewModel.errorMessage {
                    Section("Error") {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                    }
                }

                if let result = viewModel.result {
                    ResultSummaryView(result: result)
                }
            }
            .navigationTitle("Latent Geometry")
        }
    }
}
