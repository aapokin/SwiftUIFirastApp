//
//  EmotionDescriptionEnterView.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 12/11/25.
//

import SwiftUI

// Экран ввода комментария
struct EmotionDescriptionEnterView: View {
    let selectedDate: Date
    let activeEmotions: [Emotion]
  //  let onSave: (EmotionEntry) -> Void

    @State private var descriptionText = ""
    @Environment(\.presentationMode) private var presentationMode

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach(activeEmotions.indices, id: \.self) { index in
                   let emotion = activeEmotions[index]
                   HStack(spacing: 12) {
                       Circle()
                           .fill(emotion.color) // Используем цвет из структуры Emotion
                           .frame(width: 24, height: 24)

                       Text(emotion.emotion.rawValue) // Обращаемся к rawValue из enum Emotions
                           .font(.body)
                   }
               }
          }
          .padding(.bottom, 24)
        
        VStack {
            Text("Введите комментарий")
                .font(.headline)
                .padding()

            TextEditor(text: $descriptionText)
                .frame(height: 150)
                .border(Color.gray.opacity(0.5))
                .padding()

            Button("Сохранить запись") {
//                let emotionsDict = Dictionary(uniqueKeysWithValues: activeEmotions)
//                let newEntry = EmotionEntry(
//                    date: selectedDate,
//                    emotions: emotionsDict,
//                    description: descriptionText
//                )
//                onSave(newEntry)
                presentationMode.wrappedValue.dismiss()
            }
            .padding()
            .disabled(descriptionText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            
            Spacer()
        }
        .padding()
        .navigationTitle("Комментарий")
    }
}

#Preview {
    
    EmotionDescriptionEnterView(selectedDate: Date(), activeEmotions: [])
    
}
