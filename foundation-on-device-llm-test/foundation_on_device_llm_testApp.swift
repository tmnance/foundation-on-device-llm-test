//
//  foundation_on_device_llm_testApp.swift
//  foundation-on-device-llm-test
//
//  Created by Tim Nance on 10/2/25.
//

import SwiftUI
import CoreData

@main
struct foundation_on_device_llm_testApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
