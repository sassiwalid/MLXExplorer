//
//  ModelManager.swift
//  MLXExplorer
//
//  Created by Walid SASSI on 30/03/2026.
//

import MLXLLM
import MLXLMCommon
import Hub

import SwiftUI

@Observable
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
    private var session: ChatSession?

    func downloadModel() async {
        downloadState = .downloading(progress: 0)
                do {
                    modelContainer = try await LLMModelFactory.shared.loadContainer(
                        configuration: LLMRegistry.mistral7B4bit  // config prédéfinie dans le registry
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

        do {
            
            output = try await chatSession.respond(to: prompt)
            
        } catch {
            output = error.localizedDescription
        }
        
        generationState = .idle
        
    }

}
