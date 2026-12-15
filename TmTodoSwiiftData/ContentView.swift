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
    @Query(sort: \DripData.updatedAt, order: .reverse) private var dripDatas: [DripData]

    @State private var textFieldInput = ""
    @State private var selectedDripData: DripData? = nil
    
    // 詳細画面への画面遷移を制御するフラグ
    @State private var navigateToDetail = false

    var body: some View {
        NavigationStack{
            VStack {
                Text("  ドリップ方法・豆リスト  件数: \(dripDatas.count)")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                    .font(.title2)
                List {
                    ForEach(dripDatas) { dripData in
                        VStack{
                            HStack(alignment: .top) {
                                Image(systemName: "checkmark.seal.fill")
                                    .opacity(dripData.isDone ? 1.0 : 0)
                                Text("豆の種類：")
                                Text("\(dripData.beansType)")
                            }
                            HStack{
                                Spacer()
                                Text(dripData.registerDate.formatted())
                            }
                        }
                        .padding(.vertical, 2)
                        .padding(.horizontal, 1)
                        .background(selectedDripData == dripData ? Color.accentColor.opacity(0.2) : Color.clear)
                        .cornerRadius(6)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            selectedDripData = dripData
                            textFieldInput = dripData.beansType
                        }
                    }
                    .onDelete(perform: { indexSet in
                        for index in indexSet {
                            delete(dripData: dripDatas[index])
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
                        if let selectedDripData {
                            // 選択中ならテキストで更新
                            updateContent(dripData: selectedDripData, newContent: textFieldInput)
                            textFieldInput = ""
                            self.selectedDripData = nil
                        } else {
                            // 選択がなければ、空（または入力があればその文字）で新規作成して詳細へ
                            let contentToSave = textFieldInput.isEmpty ? "新規のやること" : textFieldInput
                            let newDripData = addAndReturn(beansType: contentToSave)
                            selectedDripData = newDripData
                            textFieldInput = ""
                            navigateToDetail = true
                        }
                    }, label: {
                        Text(selectedDripData == nil ? "新規作成して詳細へ" : "更新")
                            .font(.headline)
                    })
                     .disabled(textFieldInput.isEmpty)
                    // 選択状態のときはdone切り替えを表示
                    if selectedDripData != nil {
                        Button {
                            toggleDone()
                        } label: {
                            Text("done切り替え")
                        }
                        .padding(.leading, 12)

                        Button("選択キャンセル") {
                            selectedDripData = nil
                            textFieldInput = ""
                        }
                        .font(.caption)
                    }
                }//HStack
            }//VStack
            .contentShape(Rectangle())
            .onTapGesture {
                // リストやボタン以外の余白部分をタップしたときに選択を解除
                selectedDripData = nil
                textFieldInput = ""
            }
            .navigationTitle("詳細（右）からも新規作成できる")
            .navigationBarTitleDisplayMode(.inline) // ここを .inline にする
            .toolbar {
                ToolbarItem(placement: .automatic) {
                    Button {
//                        if selectedDripData != nil {
//                            // 選択されている場合はそのまま詳細へ飛ぶフラグを立てる
//                            navigateToDetail = true
//                        } else {
//                            // 選択されていない場合は新しく作ってから詳細へ飛ぶ
//                            let newDripData = addAndReturn(content: "豆は")
//                            selectedDripData = newDripData
//                            navigateToDetail = true
//                        }
                        if selectedDripData != nil {
//                         選択されていない場合は新しく作ってから詳細へ飛ぶ
                            navigateToDetail = true
                        } else if textFieldInput == "" {
//                            選択されて、テキスト入力がない
                            let newDripData = addAndReturn(beansType: "豆は")
                            selectedDripData = newDripData
                            navigateToDetail = true
                        } else {
                            // 選択されて、テキスト入力がある・テキストで新規作成して詳細へ
//                            let newDripData = addAndReturn(beansType: "豆は")
//                            selectedDripData = newDripData
//                            navigateToDetail = true
                            let contentToSave = textFieldInput.isEmpty ? "豆は？" : textFieldInput
                            let newDripData = addAndReturn(beansType: contentToSave)
                            selectedDripData = newDripData
                            textFieldInput = ""
                            navigateToDetail = true

                        }
                    } label: {
//                        選択されているかでボタンの表示を変える
                        Text((selectedDripData != nil) ? "詳細" : "新規作成")
                    }
                }
            }
            // 新規作成時や詳細ボタン押下時に自動で詳細画面へ遷移するためのNavigationLink
            .navigationDestination(isPresented: $navigateToDetail) {
                if let selectedDripData {
                    DetailView(dripData: selectedDripData)
                }
            }
        }//NavigationStack
    }//body
//  空のデータを作成するだけ
    private func addAndReturn(beansType: String) -> DripData {
        let data = DripData(beansType: beansType)
        context.insert(data)
        try? context.save()
        return data
    }

    private func delete(dripData: DripData) {
        if selectedDripData == dripData {
            selectedDripData = nil
            textFieldInput = ""
        }
        context.delete(dripData)
        try? context.save()
    }

    private func updateContent(dripData: DripData, newContent: String) {
        dripData.beansType = newContent
        dripData.updatedAt = Date()
        try? context.save()
    }

    private func toggleDone() {
        guard let selectedDripData else { return }
        selectedDripData.isDone.toggle()
        try? context.save()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: DripData.self, inMemory: true)
}
