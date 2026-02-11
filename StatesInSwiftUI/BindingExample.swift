//
//  BindingExample.swift
//  StatesInSwiftUI
//
//  Created by Manyuchi, Carrington C on 2026/02/11.
//

import SwiftUI

struct BindingExample: View {
    @State private var color1: Color = .red
    @State private var color2: Color = .green
    @State private var color3: Color = .blue
    var body: some View {
        ZStack {
            Color
                .blue
                .opacity(0.3)
                .ignoresSafeArea()
            
            VStack {
                HStack {
                    RectangleView(color: color1)
                    RectangleView(color: color2)
                    RectangleView(color: color3)
                }
                
                ColorPicker("Left Rectangle", selection: $color1)
                ColorPicker("Center rectangle", selection: $color2)
                ColorPicker("Right rectangle", selection: $color3)
            }
            
            
        }
    }
}

#Preview {
    BindingExample()
}
