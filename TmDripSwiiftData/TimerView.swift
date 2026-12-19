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
    
    // 外部から渡された dripData を受け取るプロパティ
    var dripData: DripData

    var body: some View {
        VStack(spacing: 12) {
            Text("豆の種類: \(dripData.beansType)")
                .font(.title)
            Text("温度: \(dripData.temperature)℃")
            Text(String(format: "豆の量: %.0f g", dripData.mame))
            Text("濃さ: \(String(format: "%.0f", dripData.kosa)) g/100ml")
            Text("湯量: \(String(format: "%.0f", dripData.hotWT)) g")
            HStack {
                Text("各回の湯量: ")
                ForEach(Array(dripData.ArrayHotWT.enumerated()), id: \.offset) { idx, hotWT in
                    Text(String(format: "%.0f g　", hotWT))
                }
            }
        }
        .padding()
        .navigationTitle("タイマー")
    }
}

#Preview {
    TimerView(dripData: DripData(content: "サンプル", beansType: "エチオピア"))
        .modelContainer(for: DripData.self, inMemory: true)
}
