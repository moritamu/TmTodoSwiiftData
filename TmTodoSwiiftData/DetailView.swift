import SwiftUI
import SwiftData

struct DetailView: View {
    @Bindable var todo: Todo
    @Environment(\.modelContext) private var context

    var body: some View {
        Form {
            Section("やること・コメント") {
                TextField("詳細を入力", text: $todo.beansType)
            }
            
            Section("ステータス") {
                Toggle("完了済み", isOn: $todo.isDone)
            }
            
            Section("日時") {
                Text("登録日: \(todo.registerDate.formatted())")
                Text("更新日: \(todo.updatedAt.formatted())")
            }
        }
        .navigationTitle("Todo詳細")
        .onChange(of: todo.content) { _, _ in
            todo.updatedAt = Date()
            try? context.save()
        }
        .onChange(of: todo.isDone) { _, _ in
            todo.updatedAt = Date()
            try? context.save()
        }
    }
}
