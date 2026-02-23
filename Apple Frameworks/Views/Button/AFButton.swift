//
//  AFButton.swift
//  Apple Frameworks
//
//  Created by ENES TALHA KIR on 21.02.2026.
//

import SwiftUI

struct AFButton: View {
    var title: String
    var buttonColor : Color
    var textColor : Color
    var body: some View {
        Text(title).font(.title).fontWeight(.bold).frame(width: 280, height: 50).background(buttonColor).foregroundStyle(textColor).cornerRadius(12).padding()
    }
}

#Preview {
    AFButton(title: "TEST", buttonColor: .red, textColor: .white)
}
