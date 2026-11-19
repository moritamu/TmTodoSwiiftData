//
//  ContentView.swift
//  TmTodoSwiiftData
//
//  Created by MsMacM on 2026/11/19.
//

import SwiftUI
import SwiftData


struct ContentView: View {
    @Environment(\.modelContext) private var context
    @Query private var todos: [Todo]

    @State private var textFieldInput = ""
    @State private var selectedTodo: Todo? = nil
    @Environment(\.editMode) private var editMode

    var body: some View {
        VStack {
            TextField("todo", text: $textFieldInput)
                .padding(8)
                .border(.gray, width: 1)
                .frame(width: 240)

            HStack {
                EditButton()
                Button(action: {
                    if let selectedTodo {
                        // 選択中のTodoがある場合は編集モードとして更新
                        updateContent(todo: selectedTodo, newContent: textFieldInput)
                    } else {
                        // ない場合は新規追加
                        add(todo: textFieldInput)
                    }
                    textFieldInput = ""
                    selectedTodo = nil
                }, label: {
                    Text(selectedTodo == nil ? "add" : "update")
                })
                .disabled(textFieldInput.isEmpty)
                .padding(.trailing, 24)

                Button {
                    toggleDone()
                } label: {
                    Text("done切り替え")
                }
                .disabled(selectedTodo == nil)
                
                // 選択を解除するボタン
                if selectedTodo != nil {
                    Button("キャンセル") {
                        selectedTodo = nil
                        textFieldInput = ""
                    }
                    .font(.caption)
                }
            }
            .padding(.top, 12)
            Spacer()

            List(selection: $selectedTodo) {
                ForEach(todos) { todo in
                    HStack {
                        Image(systemName: "checkmark.seal.fill")
                            .opacity(todo.isDone ? 1.0 : 0)
                        Text("やること： \(todo.content)")
                            .padding(.trailing, 8)
                        Text("登録時間： \(todo.registerDate)")
                    }
                    .padding(.vertical, 4)
                    .padding(.horizontal, 8)
                    // 選択されている行の背景色を変更
                    .background(selectedTodo == todo ? Color.accentColor.opacity(0.2) : Color.clear)
                    .cornerRadius(6)
                    .contentShape(Rectangle()) // 行全体をタップしやすくする
                    .onTapGesture {
                        selectedTodo = todo
                        textFieldInput = todo.content // タップした内容をTextFieldに反映
                    }
                }
                .onDelete(perform: { indexSet in
                    for index in indexSet {
                        delete(todo: todos[index])
                    }
                })
            }
        }
    }

    private func add(todo: String) {
        let data = Todo(content: todo)
        context.insert(data)
    }

    private func delete(todo: Todo) {
        if selectedTodo == todo {
            selectedTodo = nil
            textFieldInput = ""
        }
        context.delete(todo)
    }

    private func updateContent(todo: Todo, newContent: String) {
        todo.content = newContent
        try? context.save()
    }

    private func toggleDone() {
        guard let selectedTodo else { return }
        selectedTodo.isDone.toggle()
        try? context.save()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Todo.self)
}
