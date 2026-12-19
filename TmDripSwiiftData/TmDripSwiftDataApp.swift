//
//  TmDripSwiftDataApp.swift
//  TmDripSwiftData
//
//  Created by MsMacM on 2026/11/19.
//

import SwiftUI
import SwiftData

@main
struct TmDripSwiftDataApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: DripData.self)
        }
    }
}
