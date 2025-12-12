//
//  EmotionEntry.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 09.12.2025.
//

import Foundation
import SwiftUI

struct EmotionEntry: Identifiable, Codable {
    let id = UUID()
    var date: Date
    var emotions: [Emotion]           // 1 или 2 эмоции
    var description: String            // Текстовое описание


    init(date: Date,
         emotions: [Emotion],
         description: String) {
        self.date = date
        self.emotions = emotions
        self.description = description
    }
}
