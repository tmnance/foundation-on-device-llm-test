//
//  ContentView.swift
//  foundation-on-device-llm-test
//
//  Created by Tim Nance on 10/2/25.
//

import SwiftUI
import FoundationModels

struct ContentView: View {
    @State var model = LMModel()
    @FocusState private var isInputTextFocused: Bool
    private var isSendActionEnabled: Bool { !model.inputText.isEmpty && !model.session.isResponding }
    @State private var thinkingOpacityValue: Double = 1.0

    var body: some View {
        ZStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 12) {
                    ForEach(model.session.transcript) { entry in
                        Group {
                            switch entry {
                            case .prompt(let prompt):
                                MessageView(segments: prompt.segments, isUser: true)
                                    .transition(.offset(y: 500))
                                    .padding(.trailing)
                            case .response(let response):
                                MessageView(segments: response.segments, isUser: false)
                                    .padding(.leading, 10)
                            default:
                                EmptyView()
                            }
                        }
                    }
                }
                .animation(.easeInOut, value: model.session.transcript)

                if model.isAwaitingResponse {
//                    if let last = model.session.transcript.last, case .response = last {
                        Text("Thinking...").bold()
                            .opacity(thinkingOpacityValue)
                            .padding(.leading)
                            .offset(y: 15)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .onAppear {
                                withAnimation(.easeInOut(duration: 1).repeatForever(autoreverses: true)) {
                                    self.thinkingOpacityValue = 0.5
                                }
                            }
//                    }
                }
            }
            .defaultScrollAnchor(.bottom, for: .sizeChanges)
            .safeAreaPadding(.bottom, 100)

            HStack {
                TextField("ask me anything...", text: $model.inputText, axis: .vertical)
                    .focused($isInputTextFocused)
                    .textFieldStyle(.plain)
                    .disabled(model.session.isResponding)
                    .frame(height: 55)
                    .onSubmit {
                        model.sendMessage()
                        isInputTextFocused = true
                    }

                Button {
                    model.sendMessage()
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundStyle(isSendActionEnabled ? .primary :  Color.gray.opacity(0.6))
                }
                .disabled(!isSendActionEnabled)
            }
            .padding(.horizontal)
            .glassEffect(.regular.interactive())
            .padding()
            .frame(maxHeight: .infinity, alignment: .bottom)
        }
        .onAppear {
            isInputTextFocused = true
        }
    }
}

#Preview {
    ContentView()
}
