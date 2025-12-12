//
//  EmotionEnterView.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 19.11.2025.
//

import SwiftUI

struct EmotionEnterView: View {
    
    @ObservedObject var viewModel: EmotionDiaryViewModel
    @Binding var selection: Int
    
    // Хранение даты и врменеия связанное с DataTimeView
    @State var selectedDate: Date = Date()
    
    // Хранение значения слайдера и активности слайдера в виде словаря Вид этоцмм - значение
    @State private var sliderValues: [Emotions: Double] = [:]
    @State private var sliderVisibles: [Emotions: Bool] = [:]
    
    //Хранение эмоции для работы по умолчанию текущее дата и время
    // TODO перенести инициализацию в OnAppea
   // @State var emotionEntry: EmotionEntry = EmotionEntry(date: Date(), emotions: [], description: "")
    
    var body: some View {
        VStack(spacing: 0){
            // отображаем вью для даты и времении
            DateTimeView(selectedDate: $selectedDate)
            
            ScrollView {
                VStack(spacing: 12) {
                    // перебираем все эмоции ил перечня enum
                    
                    // определяем количество активных эмоций по каоличеству true в словаре
                    let activeCount = sliderVisibles.values.filter { isActive in
                        isActive == true
                    }.count
                    
                    ForEach(Emotions.allCases) { emotion in
                        
                        // Определяем активна ли эмоция (по наличию в словаре true)
                        let isActive = sliderVisibles[emotion] ?? false



                        EQSliderView(
                            //
                            sliderValue: Binding(
                                // читаем значение,если есть в словаре, либо 0,5
                                get: { sliderValues[emotion] ?? 0.5 },
                                // Записываем новое значение в словарь
                                set: { newValue in
                                    sliderValues[emotion] = newValue}
                            ),
                            sliderVisible: Binding(
                                // Либо значение из словаря, либо false
                                get: { sliderVisibles[emotion] ?? false },
                                // Проверяем если уже активно или если количество меньше максимально возможного то true
                                set: { newValue in
                                    if newValue {
                                        if activeCount < maxActiveEmotions || isActive {
                                            sliderVisibles[emotion] = true
                                        }
                                    } else {
                                        sliderVisibles[emotion] = false
                                    }
                                }
                            ),
                            startColor: emotion.gradientColors.first ?? .blue,
                            endColor: emotion.gradientColors.last ?? .purple,
                            beginDescription: emotion.shadeExpressions.first ?? "Weak",
                            continueDescription: emotion.shadeExpressions[1],
                            endDescription: emotion.shadeExpressions.last ?? "Strong"
                        )
                        // Отключаем если не активен и количество эмоций больше или равно максимальному
                        .disabled(!isActive && activeCount >= maxActiveEmotions)
                        // Устанавливаем олупрозрачным, еслинедоступно для выбора
                        .opacity(!isActive && activeCount >= maxActiveEmotions ? 0.5 : 1.0)
                    }
                }
                .padding()
            }
            
        //    Text(selectedDate, formatter: dateFormatter)

            Button(action: {

                let enteredEmotions =
                sliderVisibles.compactMap { (key, isVisible) -> Emotion? in
                    guard isVisible, let value = sliderValues[key] else { return nil }
                    return Emotion(emotion: key, intensity: value)
                }
             //   let emotionEntry: EmotionEntry = EmotionEntry(date: selectedDate, emotions: enteredEmotions, description: "")
                
                viewModel.addEntry(date: selectedDate, emotions: enteredEmotions, description: "")

                // Очистить локальные состояния после добавления
                sliderValues = [:]
                sliderVisibles = [:]
                selectedDate = Date()
                
                // Переключаемся на вкладку с листом эмоций
                selection = 5
   
                }) {
                    Text(NSLocalizedString("next_button", comment: ""))
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.vertical, 10)
                .padding(.horizontal, 20)
        }
    }
}

#Preview {
    
    EmotionEnterView(viewModel: EmotionDiaryViewModel(), selection: .constant(2), selectedDate: Date())
    
}
