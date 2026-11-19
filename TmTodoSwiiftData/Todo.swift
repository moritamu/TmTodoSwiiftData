//
//  Todo.swift
//  TmTodoSwiiftData
//
//  Created by MsMacM on 2026/11/19.
//

import Foundation
import SwiftData

@Model
final class Todo {
    var content: String
    var isDone: Bool
    var registerDate: Date//ここでletはSwift6から使えなくなった

    init(content: String) {
        self.content = content
        isDone = false
        registerDate = Date()
    }
}
