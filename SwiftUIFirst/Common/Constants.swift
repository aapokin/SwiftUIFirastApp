//
//  Constants.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 12/10/25.
//

import Foundation

let mockEmotion = Emotion(emotion: .surprise, intensity: 0.5)

struct Constants {
    static let elementHeight: CGFloat = 44
    static let elementSpacing: CGFloat = 5
    static let cornerRadius: CGFloat = 12
    
    static let gradientHeight: CGFloat = 10
    
    static let holesCount: Int = 25
    static let holeSize: CGSize = CGSize(width: 20, height: 20)
    
    static let baseFontSize: CGFloat = 13
    static let textHeight: CGFloat = 30
}

// Максимальное количество активных эмоций
let maxActiveEmotions = 2


let dateFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .medium
    formatter.timeStyle = .none
    return formatter
}()

let timeFormatter: DateFormatter = {
    let formatter = DateFormatter()
    formatter.dateStyle = .none
    formatter.timeStyle = .short
    return formatter
}()
