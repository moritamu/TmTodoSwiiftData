//
//  SampleView.swift
//  TmTodoSwiiftData
//
//  Created by MsMacM on 2026/12/11.
//

import SwiftUI

struct SampleView: View {
    @State private var myDouble: Double = 0.234
    @State private var numberFormatter: NumberFormatter = {
        var nf = NumberFormatter()
        nf.numberStyle = .decimal
        return nf
    }()

    var body: some View {
        VStack {
            TextField(
                value: $myDouble,
                formatter: numberFormatter
            ) {
                Text("Double")
            }
            .frame(width: 200)
            .padding(.leading)
            .border(.blue, width: 1)
            .backgroundStyle(.blue)
            .font(.largeTitle)
            .multilineTextAlignment(.center) // 👈 これを追加
            
            Text(myDouble, format: .number)
            Text(myDouble, format: .number.precision(.significantDigits(5)))
            Text(myDouble, format: .number.notation(.scientific))
        }
    }
}

#Preview {
    SampleView()
}
