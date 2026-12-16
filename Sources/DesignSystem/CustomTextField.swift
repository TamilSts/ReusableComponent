//
//  CustomTextField.swift
//
//
//  Created by tamil on 16/12/26.
//

import SwiftUI

public struct CustomTextField: View {

    private let title: String
    @Binding private var text: String
    private let isSecure: Bool

    public init(
        title: String,
        text: Binding<String>,
        isSecure: Bool = false
    ) {
        self.title = title
        self._text = text
        self.isSecure = isSecure
    }

    public var body: some View {
        Group {
            if isSecure {
                SecureField(title, text: $text)
            } else {
                TextField(title, text: $text)
                    .textInputAutocapitalization(.never)
            }
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: 10))
    }
}
