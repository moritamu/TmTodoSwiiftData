//
//  DripData.swift
//  TmTodoSwiiftData
//
//  Created by MsMacM on 2026/11/19.
//

import Foundation
import SwiftData

@Model
final class DripData {
    var content: String
    var isDone: Bool
    var mame: Double
    var kosa: Double
    var beansType: String
    var temperature: Int
    var star: Int
    var updatedAt: Date
    var registerDate: Date

    var hotWT: Double {//湯量合計
        get {
            return mame / kosa * 100.0
        }
    }
    var ArrayHotWT: [Double] {//３回それぞれの湯量
        return [hotWT * 0.2, hotWT * 0.4, hotWT]
    }

    // デフォルト付きで全プロパティを初期化する
    init(
        content: String = "新規",
        isDone: Bool = false,
        mame: Double = 12,
        kosa: Double = 6,
        beansType: String = "モカグジ",
        temperature: Int = 94,
        star: Int = 4,
        updatedAt: Date = .now,
        registerDate: Date = .now
    ) {
        self.content = content
        self.isDone = isDone
        self.mame = mame
        self.kosa = kosa
        self.beansType = beansType
        self.temperature = temperature
        self.star = star
        self.updatedAt = updatedAt
        self.registerDate = registerDate
    }
}
