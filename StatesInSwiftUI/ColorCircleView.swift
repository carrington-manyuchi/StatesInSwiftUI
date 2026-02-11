//
//  ColorCircleView.swift
//  StatesInSwiftUI
//
//  Created by Manyuchi, Carrington C on 2026/02/11.
//

import SwiftUI

struct ColorCircleView: View {
    let collor: Color
    let isSelected: Bool
    
    let selectedDim = 30.0
    let notSelectedDim = 20.0
    
    var dim: CGFloat {
        isSelected ? selectedDim : notSelectedDim
    }
    
    var body: some View {
        Circle()
            .fill()
    }
}

#Preview {
    ColorCircleView(collor: .blue, isSelected: true)
}
