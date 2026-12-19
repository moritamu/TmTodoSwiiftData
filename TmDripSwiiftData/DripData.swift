//
//  DripData.swift
//  TmTodoSwiiftData
//
//  Created by MsMacM on 2026/11/19.
//

import Foundation
import SwiftData

//  濃さをenumで定義
enum DensityLevel: Double, CaseIterable,Identifiable {
    case 薄い = 5.0
    case 普通 = 6.0
    case やや濃い = 7.0
    case 濃い = 8.0

    var id: Double { self.rawValue}
    var label: String { String(describing: self)}
    var value: Double { self.rawValue}
}

@Model
final class DripData {
    var content: String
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
//      DensityLevel型の計算プロパティ　enumで定義したもの、数値と文字を関連付ける。こうするとPickerで簡単に選択できる。
    var densityLevel: DensityLevel {
        get { DensityLevel(rawValue: kosa) ?? .普通 }
        set { kosa = newValue.rawValue }
    }

    // デフォルト付きで全プロパティを初期化する
    init(
        content: String = "新規",
        mame: Double = 12,
        kosa: Double = 6,
        beansType: String = "モカグジ",
        temperature: Int = 94,
        star: Int = 4,
        updatedAt: Date = .now,
        registerDate: Date = .now
    ) {
        self.content = content
        self.mame = mame
        self.kosa = kosa
        self.beansType = beansType
        self.temperature = temperature
        self.star = star
        self.updatedAt = updatedAt
        self.registerDate = registerDate
    }
}
