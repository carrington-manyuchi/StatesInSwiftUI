//
//  CustomColorPickerView.swift
//  StatesInSwiftUI
//
//  Created by Manyuchi, Carrington C on 2026/02/11.
//

import SwiftUI

struct CustomColorPickerView: View {
    @Binding var selectedColor: Color
    let text: String
    
    let colors: [Color] = [
        .red, .green, .blue, .orange, .yellow,
        .pink, .teal, .pink, .purple, .gray, .black,
        .white, .indigo, .brown, .cyan, .mint
    ]
    
    
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(text)
                .font(.headline)
                .fontWeight(.semibold)
            ScrollView(.horizontal) {
                HStack {
                    ForEach(colors, id: \.self) { color in
                        ColorCircleView(color: color, isSelected: color == selectedColor)
                            .onTapGesture {
                                withAnimation {
                                    selectedColor = color
                                }
                            }

                    }
                }
            }
            .scrollIndicators(.hidden)
            .padding(.horizontal)
            .padding(.vertical, 7)
            .background(.gray.opacity(0.2))
            .clipShape(.rect(cornerRadius: 10))
        }
        .padding()
        
    }
}

#Preview {
    CustomColorPickerView(selectedColor: .constant(.black), text: "Color")
}

