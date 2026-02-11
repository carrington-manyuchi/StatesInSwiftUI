//
//  ContentView.swift
//  StatesInSwiftUI
//
//  Created by Manyuchi, Carrington C on 2026/02/11.
//

import SwiftUI

struct ContentView: View {
    
    @State private var bgColor: Color = .green
    var fontTitle: Font = .largeTitle
    var fontSubTitle: Font = .title
    @State private var titleName = " State Example"
    @State private var subTitleName = "Exploring State"
    @State private var leftImageRotation: CGFloat = 0
    @State private var rightImageRotation: CGFloat = 0
    @State private var leftImage = "sun.horizon"
    @State private var rightImage = "moon.zzz.fill"
    
    var body: some View {
        ZStack {
            bgColor
                .opacity(0.8)
                .ignoresSafeArea()
            VStack {
                VStack(alignment: .leading) {
                    Text(titleName)
                        .font(fontTitle)
                        .fontWeight(.semibold)
                    Text(subTitleName)
                        .font(fontSubTitle)
                }
                .onTapGesture {
                    titleName = titleName == "State Example" ? "Hello" : "State Example"
                    subTitleName = subTitleName == "Exploring State" ? "Happy Coding" : "Exploring State"
                }
                
                Spacer()
                HStack {
                    Image(systemName: leftImage)
                        .imageScale(.large)
                        .rotationEffect(Angle(degrees: leftImageRotation))
                    
                    Image(systemName: rightImage)
                        .imageScale(.large)
                        .rotationEffect(Angle(degrees: rightImageRotation))
                }
                .foregroundStyle(.black)
                .onTapGesture {
                    withAnimation {
                        leftImageRotation += 90
                        rightImageRotation -= 90
                    }
                }
                
                Spacer()
                HStack {
                    Button("Background") {
                        bgColor = bgColor == .green ? .red : .green
                    }
                    Spacer()
                    Button("Images") {
                        leftImage = leftImage == "sun.horizon" ? "figure" : "sun.horizon"
                        rightImage = rightImage == "moon.zzz.fill" ? "figure.dance" : "moon.zzz.fill"
                    }
                }
            }
            .padding( .horizontal,50)
        }
    }
}


#Preview {
    ContentView()
}
