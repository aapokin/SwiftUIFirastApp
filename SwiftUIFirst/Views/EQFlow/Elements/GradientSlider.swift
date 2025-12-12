//
//  GradientSlider.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 12/10/25.
//

import SwiftUI

struct GradientSlider: View {
    @Binding var value: Double
    var range: ClosedRange<Double> = 0...1
    var startColor: Color
    var endColor: Color
    
    var body: some View {
        GeometryReader { geometry in
            
            ZStack {
                // Градиентная полоса
                RoundedRectangle(cornerRadius: 7)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [startColor, endColor]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(height: Constants.gradientHeight)
                
                // Стандартный слайдер с прозрачным треком
                Slider(value: $value, in: range)
                    .accentColor(.clear) // скрываем цвет заполненной части
                    .background(Color.clear)
                    .frame(height: Constants.elementHeight)
            }
        }
        .frame(height: Constants.elementHeight)
    }
}
