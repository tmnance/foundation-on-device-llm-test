//
//  foundation_on_device_llm_testApp.swift
//  foundation-on-device-llm-test
//
//  Created by Tim Nance on 10/2/25.
//

import SwiftUI

@main
struct foundation_on_device_llm_testApp: App {
    var body: some Scene {
        WindowGroup {
            if let message = LMModel.checkFoundationModelNotAvailableMesssage() {
                VStack(alignment: .leading) {
                    Text("Foundation Models are unavailable")
                        .font(.title2.bold())
                        .padding(.bottom, 12)
                    Text(message)
                        .font(.body)
                }
                .foregroundColor(.secondary)
                .padding()
                .padding(.top, 100)

                Spacer()
            }
            else {
                ContentView()
            }
        }
    }
}
