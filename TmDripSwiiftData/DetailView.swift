import SwiftUI
import SwiftData

struct DetailView: View {
    @Bindable var dripData: DripData
    @Environment(\.modelContext) private var context

    // TimerView への遷移を制御するフラグ
    @State private var navigateToTimer = false

    var body: some View {
        Form {
            Section("豆の種類") {
                TextField("詳細を入力", text: $dripData.beansType)
            }
            //濃さをdensityLevelを使ってPickerで表す
            Section("コーヒーの濃さ") {
                Picker("濃さ", selection: $dripData.densityLevel) {
                    ForEach(DensityLevel.allCases) { level in
                        Text(level.label).tag(level)
                    }
                }
                .pickerStyle(.segmented)
                HStack {
                    Spacer()
                    Text("濃さは：\(dripData.kosa, specifier: "%.1f")  g/100ml")
                }
            }
            
            Section("日時") {
                Text("登録日: \(dripData.registerDate.formatted())")
                Text("更新日: \(dripData.updatedAt.formatted())")
            }
            
            Section {
                Button {
                    navigateToTimer = true
                } label: {
                    HStack {
                        Spacer()
                        Text("タイマー画面へ進む")
                            .font(.headline)
                        Spacer()
                    }
                }
            }
        }
        .navigationTitle("詳細")
        .navigationDestination(isPresented: $navigateToTimer) {
            TimerView(dripData: dripData)
        }
        .onChange(of: dripData.content) { _, _ in
            dripData.updatedAt = Date()
            try? context.save()
//            onChangeで省略されている引数は、oldValueとnewValue
        }
    }
}

#Preview {
    DetailView(dripData: DripData(content: "サンプルデータ", beansType: "エチオピア"))
        .modelContainer(for: DripData.self, inMemory: true)
}
