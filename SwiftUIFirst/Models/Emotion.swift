//
//  Emotions.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 08.12.2025.
//

import Foundation
import SwiftUI

struct Emotion: Codable {
    var emotion: Emotions
    var intensity: Double
    var color: Color {
        interpolatedColor()
    }
    
    func interpolatedColor() -> Color {
        // Преобразуем Color в UIColor для извлечения RGBA
        let uiStart = UIColor(emotion.gradientColors.first ?? .white)
        let uiEnd = UIColor(emotion.gradientColors.last ?? .black)
        
        var sRed: CGFloat = 0
        var sGreen: CGFloat = 0
        var sBlue: CGFloat = 0
        var sAlpha: CGFloat = 0
        
        var eRed: CGFloat = 0
        var eGreen: CGFloat = 0
        var eBlue: CGFloat = 0
        var eAlpha: CGFloat = 0
        
        uiStart.getRed(&sRed, green: &sGreen, blue: &sBlue, alpha: &sAlpha)
        uiEnd.getRed(&eRed, green: &eGreen, blue: &eBlue, alpha: &eAlpha)
        
        // Линейная интерполяция компонентов
        let red = sRed + CGFloat(intensity) * (eRed - sRed)
        let green = sGreen + CGFloat(intensity) * (eGreen - sGreen)
        let blue = sBlue + CGFloat(intensity) * (eBlue - sBlue)
        let alpha = sAlpha + CGFloat(intensity) * (eAlpha - sAlpha)
        
        return Color(red: Double(red), green: Double(green), blue: Double(blue), opacity: Double(alpha))
    }
}

