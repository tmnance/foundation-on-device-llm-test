//
//  LMModel.swift
//  foundation-on-device-llm-test
//
//  Created by Tim Nance on 10/2/25.
//

import SwiftUI
import FoundationModels

@Observable
class LMModel {
    var inputText = "hi"
//    var isThinking = false
    var isAwaitingResponse = false
    var session = LanguageModelSession {
        """
        "You are a helpful and concise assistant. Provide clear, accurate answers in a professional context."
        """
//        """
//        "You are a helpful and sassy assistant. Provide humorous answers in a comedic context."
//        """
    }

    static func checkFoundationModelNotAvailableMesssage() -> String? {
        let systemModel = SystemLanguageModel.default // Access the default on-device model

        switch systemModel.availability {
        case .available:
            return nil
        case .unavailable(let reason):
            switch reason {
            case .appleIntelligenceNotEnabled:
                return "Apple Intelligence is not enabled by the user. Please enable Apple Intelligence in Settings."
            case .deviceNotEligible:
                return "The device is not eligible for Apple Intelligence."
            case .modelNotReady:
                return "The model is not yet ready (e.g., still downloading)."
            @unknown default:
                return "Unknown reason."
            }
        }
    }

    func sendMessage() {
        guard !inputText.isEmpty else { return }

        Task {
            do {
                let prompt = Prompt(inputText)
                inputText = ""
                isAwaitingResponse = true

//                try await Task.sleep(for: .seconds(3))
                let stream = session.streamResponse(to: prompt)
//                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
//                    self.isAwaitingResponse = true
//                }

                for try await promptResponse in stream {
                    isAwaitingResponse = false
                    print("Received: \(promptResponse)")
                }
            }
            catch {
                print("ERROR1!")
                print(error.localizedDescription)
                print("ERROR2!")
            }
        }
    }
}
