import Foundation
import HuggingFace
import MLXLLM
import MLXHuggingFace
import MLXLMCommon
import Observation
import SwiftUI
import Tokenizers

@Observable
@MainActor
class ModelManager {

    var downloadState: DownloadState = .idle
    
    var generationState: GenerationState = .idle
    
    var output: String = ""
    
    var chatSession: ChatSession?
    
    enum DownloadState {
        case idle
        case downloading(progress: Double)
        case downloaded
        case error(String)
    }
    
    enum GenerationState {
        case idle
        case generating
    }
    
    private var modelContainer: ModelContainer?
    
    func downloadModel() async {
        downloadState = .downloading(progress: 0)
        do {
            modelContainer = try await LLMModelFactory.shared.loadContainer(
                from: #hubDownloader(),
                using: #huggingFaceTokenizerLoader(),
                configuration: LLMRegistry.mistral7B4bit
            ) { progress in
                Task { @MainActor in
                    self.downloadState = .downloading(progress: progress.fractionCompleted)
                }
            }
            if let modelContainer {
                chatSession = ChatSession(modelContainer)
            }
            downloadState = .downloaded
        } catch {
            downloadState = .error(error.localizedDescription)
        }
    }
    
    func generate(prompt: String) async {
        guard let chatSession else { return }
        generationState = .generating
        output = ""
        
        do {
            
            for try await token in chatSession.streamResponse(to: prompt) {
                output += token
            }
            
        } catch {
            output = error.localizedDescription
        }
        
        generationState = .idle
    }
}
