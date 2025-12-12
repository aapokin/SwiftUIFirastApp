//
//  Emotions.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 08.12.2025.
//

import Foundation
import SwiftUI

enum Emotions: String, CaseIterable, Identifiable, Codable {
    case expectation
    case joy
    case trust
    case fear
    case surprise
    case sadness
    case displeasure
    case anger
    case shame

    var id: String { rawValue }

    //  Название эмоции
    var name: String {
        NSLocalizedString(rawValue, comment: "")
    }

    // Три "оттенка" эмоции
    var shadeExpressions: [String] {
        [
            NSLocalizedString("\(rawValue)_shade1", comment: ""),
            NSLocalizedString("\(rawValue)_shade2", comment: ""),
            NSLocalizedString("\(rawValue)_shade3", comment: "")
        ]
    }

    //  Длинное описание эмоции
    var longDescription: String {
        NSLocalizedString("\(rawValue)_longDescription", comment: "")
    }

    // Цвета для градиента
    var gradientColors: [Color] {
        switch self {
        case .expectation:
            return [Color(red: 173 / 255,
                          green: 238 / 255,
                          blue: 108 / 255,
                          opacity: 1),
                    Color(red: 113 / 255,
                          green: 178 / 255,
                          blue: 48 / 255,
                          opacity: 1)]
        case .joy:
            return [Color(red: 255 / 255,
                          green: 255 / 255,
                          blue: 99 / 255,
                          opacity: 1),
                    Color(red: 224 / 255,
                          green: 214 / 255,
                          blue: 39 / 255,
                          opacity: 1)]
        case .trust:
            return [Color(red: 230 / 255,
                          green: 238 / 255,
                          blue: 185 / 255,
                          opacity: 1),
                    Color(red: 170 / 255,
                          green: 178 / 255,
                          blue: 125 / 255,
                          opacity: 1)]
        case .fear:
            return [Color(red: 7 / 255,
                          green: 102 / 255,
                          blue: 142 / 255,
                          opacity: 1),
                    Color(red: 67 / 255,
                          green: 162 / 255,
                          blue: 202 / 255,
                          opacity: 1)]
        case .surprise:
            return [Color(red: 255 / 255,
                          green: 229 / 255,
                          blue: 46 / 255,
                          opacity: 1),
                    Color(red: 219 / 255,
                          green: 169 / 255,
                          blue: 0 / 255,
                          opacity: 1)]
        case .sadness:
            return [Color(red: 48 / 255,
                          green: 235 / 255,
                          blue: 242 / 255,
                          opacity: 1),
                    Color(red: 0 / 255,
                          green: 175 / 255,
                          blue: 182 / 255,
                          opacity: 1)]
        case .displeasure:
            return [Color(red: 201 / 255,
                          green: 198 / 255,
                          blue: 188 / 255,
                          opacity: 1),
                    Color(red: 141 / 255,
                          green: 138 / 255,
                          blue: 128 / 255,
                          opacity: 1)]
        case .anger:
            return [Color(red: 229 / 255,
                          green: 142 / 255,
                          blue: 130 / 255,
                          opacity: 1),
                    Color(red: 169 / 255,
                          green: 82 / 255,
                          blue: 70 / 255,
                          opacity: 1)]
        case .shame:
            return [Color(red: 255 / 255,
                          green: 183 / 255,
                          blue: 76 / 255,
                          opacity: 1),
                    Color(red: 214 / 255,
                          green: 123 / 255,
                          blue: 16 / 255,
                          opacity: 1)]
        }
    }
}

