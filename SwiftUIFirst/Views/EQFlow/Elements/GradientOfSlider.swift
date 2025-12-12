//
//  GradientOfSlider.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 12/10/25.
//

import SwiftUI

struct GradientOfSlider: View {

    var startColor: Color
    var endColor: Color
    
    var body: some View {
        RoundedRectangle(cornerRadius: 7)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [startColor, endColor]),
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(height: Constants.gradientHeight)
                    .frame(height: Constants.elementHeight, alignment: .center) // центрируем по вертикали
            }
}
