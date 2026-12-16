//
//  PrimaryImage.swift
//
//
//  Created by tamil on 16/12/26.
//

import SwiftUI

public struct PrimaryImage: View {

    private let imageName: String
    private let size: CGFloat

    public init(
        imageName: String,
        size: CGFloat = 60
    ) {
        self.imageName = imageName
        self.size = size
    }

    public var body: some View {
        Image(imageName)
            .resizable()
            .scaledToFit()
            .frame(width: size, height: size)
    }
}
