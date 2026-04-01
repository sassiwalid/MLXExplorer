# MLXExplorer

A native macOS app to download and run large language models (LLMs) **locally** using Apple's MLX framework.

## Overview

MLXExplorer provides a simple interface to interact with AI models directly on your Mac, without sending any data to external servers. Inference runs entirely on-device, optimized for Apple Silicon via MLX.

## Features

- **Model download** — Automatically fetches Mistral 7B Instruct (4-bit quantized, ~4 GB) from Hugging Face
- **Local inference** — Submits a prompt to the model and streams the response
- **Clean UI** — Two-column layout: prompt input on the left, response on the right

## Supported model

| Model | Size | Source |
|-------|------|--------|
| Mistral 7B Instruct 4bit | ~4 GB | mlx-community (Hugging Face) |

## Tech stack

| Component | Technology |
|-----------|------------|
| Language | Swift |
| UI | SwiftUI (macOS) |
| Concurrency | Swift async/await |
| Inference | [mlx-swift-lm](https://github.com/ml-explore/mlx-swift-lm) ≥ 2.30.6 |
| Architecture | MVVM with `@Observable` |

## Requirements

- Mac with **Apple Silicon** (M1 or later recommended)
- macOS 15 or later
- ~5 GB of free disk space
- Xcode 26.3+

## Installation

1. Clone the repository:
   ```bash
   git clone <repo-url>
   cd MLXExplorer
   ```
2. Open `MLXExplorer.xcodeproj` in Xcode
3. Run the **MLXExplorer** target (`⌘R`)

## Usage

1. **Download the model** — Click *Download* and wait for the progress bar to complete
2. **Enter a prompt** — Edit the text in the *Prompt* area
3. **Generate** — Click *Generate* and read the response in the right panel

## Project structure

```
MLXExplorer/
├── MLXExplorerApp.swift   # App entry point
├── ContentView.swift      # UI (HSplitView)
└── ModelManager.swift     # Model download and text generation
```
