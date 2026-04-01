//
//  FanucApp.swift
//  Fanuc
//
//  Created by Jason Waldner on 4/1/26.
//

import SwiftUI
import CoreData

@main
struct FanucApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
