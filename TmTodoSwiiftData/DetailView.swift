import SwiftUI
import SwiftData

struct DetailView: View {
    @Bindable var dripData: DripData
    @Environment(\.modelContext) private var context

    var body: some View {
        Form {
            Section("豆の種類") {
                TextField("詳細を入力", text: $dripData.beansType)
            }
            
            Section("濃さ") {
                HStack {
                    TextField("コーヒーの濃さ", value: $dripData.kosa, format: .number)
                    Text(" g/100ml")
                    Spacer()
                }
            }

            Section("") {
                Toggle("完了済み", isOn: $dripData.isDone)
            }

            Section("ステータス") {
                Toggle("完了済み", isOn: $dripData.isDone)
            }
            
            Section("日時") {
                Text("登録日: \(dripData.registerDate.formatted())")
                Text("更新日: \(dripData.updatedAt.formatted())")
            }
        }
        .navigationTitle("詳細")
        .onChange(of: dripData.content) { _, _ in
            dripData.updatedAt = Date()
            try? context.save()
//            onChangeで省略されている引数は、oldValueとnewValue
        }
        .onChange(of: dripData.isDone) { _, _ in
            dripData.updatedAt = Date()
            try? context.save()
        }
    }
}

#Preview {
    DetailView(dripData: DripData(content: "サンプルデータ", beansType: "エチオピア"))
        .modelContainer(for: DripData.self, inMemory: true)
}
