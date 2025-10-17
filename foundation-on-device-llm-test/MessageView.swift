//
//  MessageView.swift
//  foundation-on-device-llm-test
//
//  Created by Tim Nance on 10/2/25.
//

import SwiftUI
import FoundationModels

struct MessageView: View {
    let segments: [Transcript.Segment]
    let isUser: Bool
    
    var body: some View {
        VStack {
            ForEach(segments, id: \.id) { segment in
                switch segment {
                case .text(let text):
                    Text(text.content)
                        .textSelection(.enabled)
                        .padding(10)
                        .background(isUser ? Color.gray.opacity(0.2) : .clear, in: .rect(cornerRadius: 12))
                        .frame(maxWidth: .infinity, alignment: isUser ? .trailing : .leading)
                case .structure:
                    EmptyView()
                @unknown default:
                    EmptyView()
                }
            }
        }
        .frame(maxWidth: .infinity)
    }
}
