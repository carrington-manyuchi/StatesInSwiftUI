//
//  RectangleView.swift
//  StatesInSwiftUI
//
//  Created by Manyuchi, Carrington C on 2026/02/11.
//

import SwiftUI

struct RectangleView: View {
    let dim: CGFloat
    let color: Color
    
    init(dim: CGFloat = 50, color: Color) {
        self.dim = dim
        self.color = color
    }
    
    var body: some View {
        RoundedRectangle(cornerRadius: 10)
            .fill(color)
            .frame(width: dim, height: dim)
    }
}

#Preview {
    RectangleView(color: .blue)
}
