//
//  ContentView.swift
//  MLXExplorer
//
//  Created by Walid SASSI on 30/03/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var manager = ModelManager()
    @State private var prompt = "explain Quantization in 3 lines"
    var body: some View {
        HSplitView{
            VStack(alignment: .leading, spacing: 16) {
                GroupBox("Modele") {
                    VStack(
                        alignment: .leading,
                        spacing: 8
                    ) {
                        
                        Text("Mistral 7B Instruct 4bit")
                            .font(.headline)
                        Text("~4 Go — mlx-community")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                        
                        switch manager.downloadState {
                        case .idle:
                            Button("Download") {
                                Task { await manager.downloadModel()}
                            }
                            .buttonStyle(.borderedProminent)
                        case .downloading(let progress):
                            
                            VStack(alignment: .leading, spacing: 4) {
                                ProgressView(value: progress)
                                Text("\(Int(progress * 100))%")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            
                        case .downloaded:
                            
                            Label("Ready", systemImage: "checkmark.circle.fill")
                                .foregroundStyle(.green)
                            
                        case .error(let msg):
                            Label(msg, systemImage: "xmark.circle.fill")
                                .foregroundStyle(.red)
                                .font(.caption)
                        }
                        
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                
                GroupBox("Prompt") {
                    TextEditor(text: $prompt)
                        .font(.system(.body,design: .monospaced))
                        .frame(height: 100)
                }
                
                Button("Generate") {
                    Task { await manager.generate(prompt: prompt) }
                }
                .buttonStyle(.borderedProminent)
                .disabled( manager.generationState == .generating)
                
                Spacer()
            }
            
            GroupBox("Réponse") {
                ScrollView {
                    Text(manager.output.isEmpty ? "Response should appear here" : manager.output)
                        .font(.system(.body, design: .monospaced))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .textSelection(.enabled)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
