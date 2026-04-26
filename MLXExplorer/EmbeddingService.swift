import Foundation
import HuggingFace
import MLXEmbedders
import MLXHuggingFace
import MLXLMCommon
import Tokenizers

import Combine

@MainActor
class EmbeddingService: ObservableObject {
    @Published var isLoading = false
    private var container: EmbedderModelContainer?

    func loadModel() async {
        isLoading = true
        defer { isLoading = false }

        do {
            container = try await EmbedderModelFactory.shared.loadContainer(
                from: #hubDownloader(),
                using: #huggingFaceTokenizerLoader(),
                configuration: EmbedderRegistry.nomic_text_v1_5
            )
        } catch {
            print("Model load failed: \(error)")
        }
    }
}

