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
    init() {
        Resolver.shared.injectModules()
    }
    var body: some Scene {
        WindowGroup {
            HomeView()
        }
    }
}
