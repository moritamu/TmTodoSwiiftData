//
//  TmTodoSwiiftDataApp.swift
//  TmTodoSwiiftData
//
//  Created by MsMacM on 2026/11/19.
//

import SwiftUI
import SwiftData

@main
struct TmTodoSwiiftDataApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: DripData.self)
        }
    }
}
