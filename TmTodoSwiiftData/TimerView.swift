//
//  TimerView.swift
//  TmTodoSwiiftData
//
//  Created by MsMacM on 2026/12/04.
//

import SwiftUI
import SwiftData

struct TimerView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \DripData.updatedAt, order: .reverse) private var dripDatas: [DripData]

    var body: some View {
        Group {
            if let firstDripData = dripDatas.first {
                // 2回目以降：配列のトップのデータを表示
                VStack(spacing: 12) {
                    Text("豆の種類: \(firstDripData.beansType)")
                        .font(.title)
                    Text("温度: \(firstDripData.temperature)℃")
                    Text(String(format: "豆の量: %.0f g", firstDripData.mame))
                    Text("濃さ: \(String(format: "%.0f",firstDripData.kosa)) g/100ml")
                    Text("湯量: \(String(format: "%.0f",firstDripData.hotWT)) g")
                    HStack {
                        Text("各回の湯量: ")
                        ForEach(Array(firstDripData.ArrayHotWT.enumerated()), id: \.offset) { idx, hotWT in
                            Text(String(format: "%.0f g　", hotWT))
                        }
                    }
                }
                .padding()
            } else {
                // 初回：データがないので初期値を使って作成・保存して表示
                Color.clear
                    .onAppear {
                        let newDripData = DripData()
                        context.insert(newDripData)
                        try? context.save()
                    }
            }
        }
    }
}

#Preview {
    TimerView()
        .modelContainer(for: DripData.self, inMemory: true)
}
