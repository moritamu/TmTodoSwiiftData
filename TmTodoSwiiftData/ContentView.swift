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
    @Query(sort: \Todo.updatedAt, order: .reverse) private var todos: [Todo]

    @State private var textFieldInput = ""
    @State private var selectedTodo: Todo? = nil
    
    // 詳細画面への画面遷移を制御するフラグ
    @State private var navigateToDetail = false

    var body: some View {
        NavigationStack{
            VStack {
                Text("  ドリップ方法リスト  件数: \(todos.count)")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .font(.title2)
                List {
                    ForEach(todos) { todo in
                        VStack{
                            HStack(alignment: .top) {
                                Image(systemName: "checkmark.seal.fill")
                                    .opacity(todo.isDone ? 1.0 : 0)
                                Text("豆の種類：")
                                Text("\(todo.beansType)")
                            }
                            HStack{
                                Spacer()
                                Text(todo.registerDate.formatted())
                            }
                        }
                        .padding(.vertical, 2)
                        .padding(.horizontal, 1)
                        .background(selectedTodo == todo ? Color.accentColor.opacity(0.2) : Color.clear)
                        .cornerRadius(6)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            selectedTodo = todo
                            textFieldInput = todo.beansType
                        }
                    }
                    .onDelete(perform: { indexSet in
                        for index in indexSet {
                            delete(todo: todos[index])
                        }
                    })
                }//List
                
                Text("コーヒー豆の種類を入力")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .font(.title2)
                
                TextField("豆の種類", text: $textFieldInput, axis: .vertical)
                    .padding(8)
                    .border(.gray, width: 1)
                    .frame(width: 300)

                HStack {
                    // テキストが空でもタップ可能にし、新規作成して詳細へ飛ぶ
                    Button(action: {
                        if let selectedTodo {
                            // 選択中ならテキストで更新
                            updateContent(todo: selectedTodo, newContent: textFieldInput)
                            textFieldInput = ""
                            self.selectedTodo = nil
                        } else {
                            // 選択がなければ、空（または入力があればその文字）で新規作成して詳細へ
                            let contentToSave = textFieldInput.isEmpty ? "新規のやること" : textFieldInput
                            let newTodo = addAndReturn(todo: contentToSave)
                            selectedTodo = newTodo
                            textFieldInput = ""
                            navigateToDetail = true
                        }
                    }, label: {
                        Text(selectedTodo == nil ? "新規作成して詳細へ" : "更新")
                            .font(.headline)
                    })
                     .disabled(textFieldInput.isEmpty)
                    // 選択状態のときはdone切り替えを表示
                    if selectedTodo != nil {
                        Button {
                            toggleDone()
                        } label: {
                            Text("done切り替え")
                        }
                        .padding(.leading, 12)

                        Button("選択キャンセル") {
                            selectedTodo = nil
                            textFieldInput = ""
                        }
                        .font(.caption)
                    }
                }//HStack
            }//VStack
            .contentShape(Rectangle())
            .onTapGesture {
                // リストやボタン以外の余白部分をタップしたときに選択を解除
                selectedTodo = nil
                textFieldInput = ""
            }
            .navigationTitle("詳細（右）からも新規作成できる")
            .navigationBarTitleDisplayMode(.inline) // ここを .inline にする
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    Button {
                        if let selectedTodo {
                            // 選択されている場合はそのまま詳細へ飛ぶフラグを立てる
                            navigateToDetail = true
                        } else {
                            // 選択されていない場合は新しく作ってから詳細へ飛ぶ
                            let newTodo = addAndReturn(todo: "豆は")
                            selectedTodo = newTodo
                            navigateToDetail = true
                        }
                    } label: {
//                        選択されているかでボタンの表示を変える
                        Text((selectedTodo != nil) ? "詳細" : "新規作成")
                    }
                }
            }
            // 新規作成時や詳細ボタン押下時に自動で詳細画面へ遷移するためのNavigationLink
            .navigationDestination(isPresented: $navigateToDetail) {
                if let selectedTodo {
                    DetailView(todo: selectedTodo)
                }
            }
        }//NavigationStack
    }//body
//  空のデータを作成するだけ
    private func addAndReturn(todo: String) -> Todo {
        let data = Todo(beansType: todo)
        context.insert(data)
        try? context.save()
        return data
    }

    private func delete(todo: Todo) {
        if selectedTodo == todo {
            selectedTodo = nil
            textFieldInput = ""
        }
        context.delete(todo)
        try? context.save()
    }

    private func updateContent(todo: Todo, newContent: String) {
        todo.beansType = newContent
        todo.updatedAt = Date()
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
        .modelContainer(for: Todo.self, inMemory: true)
}
