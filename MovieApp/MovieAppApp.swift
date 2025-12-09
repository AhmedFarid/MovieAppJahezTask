//
//  MovieAppApp.swift
//  MovieApp
//
//  Created by Farido on 09/12/2025.
//

import SwiftUI
import CoreData

@main
struct MovieAppApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
