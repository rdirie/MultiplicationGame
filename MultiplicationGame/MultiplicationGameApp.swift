//
//  MultiplicationGameApp.swift
//  MultiplicationGame
//
//  Created by Rayyan Dirie on 8/30/25.
//

import SwiftUI

@main
struct MultiplicationGameApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
