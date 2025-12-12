//
//  EQSliderView.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 05.12.2025.
//

import SwiftUI



struct EQSliderView: View {
    @Binding var sliderValue: Double
    @Binding var sliderVisible: Bool
    @State private var showInfoAlert: Bool = false
    
    var startColor: Color = mockEmotion.emotion.gradientColors.first ?? .red
    var endColor: Color = mockEmotion.emotion.gradientColors.last ?? .red
    var beginDescription: String = mockEmotion.emotion.shadeExpressions[0]
    var continueDescription: String = mockEmotion.emotion.shadeExpressions[1]
    var endDescription: String = mockEmotion.emotion.shadeExpressions[2]
    
    var body: some View {
        VStack(spacing: 0) {
            // Верхняя строка: тексты с long press для показа информации
            HStack(spacing: 20) {
                let baseColor = Color.primary
                let sliderVal = CGFloat(sliderValue)
                
                let beginOpacity = max(0.3, 1.0 - sliderVal * 0.7)
                let continueOpacity = 0.3 + (1.0 - abs(sliderVal - 0.5) * 2) * 0.7
                let endOpacity = max(0.3, sliderVal * 0.7 + 0.3)
                
                let beginScale: CGFloat = max(1.0, 2.0 - sliderVal * 2)
                let continueScale: CGFloat = 1.0 + (1.0 - abs(sliderVal - 0.5) * 2) * 1
                let endScale: CGFloat = max(1.0, sliderVal * 2)
                
                let baseFontSize: CGFloat = 13
                let textHeight: CGFloat = 30
                
                Text(beginDescription)
                    .font(.system(size: baseFontSize * beginScale))
                    .foregroundColor(baseColor.opacity(Double(beginOpacity)))
                    .animation(.easeInOut, value: sliderValue)
                    .frame(height: textHeight)
                    .lineLimit(1)
     //               .frame(maxWidth: .infinity, alignment: .leading)
                
               
                Text(continueDescription)
                    .font(.system(size: baseFontSize * continueScale))
                    .foregroundColor(baseColor.opacity(Double(continueOpacity)))
                    .animation(.easeInOut, value: sliderValue)
                    .frame(height: textHeight)
                    .lineLimit(1)
   //                 .frame(maxWidth: .infinity, alignment: .center)
                
                
                
                Text(endDescription)
                    .font(.system(size: baseFontSize * endScale))
                    .foregroundColor(baseColor.opacity(Double(endOpacity)))
                    .animation(.easeInOut, value: sliderValue)
                    .frame(height: textHeight)
                    .lineLimit(1)
   //                 .frame(maxWidth: .infinity, alignment: .trailing)
            }
            
            
            // Обработка долгого нажатия на всю строку с текстами
            .contentShape(Rectangle()) // чтобы жест срабатывал на пустых местах
            .onLongPressGesture {
                showInfoAlert = true
            }
            
            // TODO Переделать на показ описания эмоции
            .alert(isPresented: $showInfoAlert) {
                Alert(
                    title: Text(NSLocalizedString("sliderInfoTitle", comment: "")),
                    message: Text(NSLocalizedString("sliderInfoDescription", comment: "") + String(format: "%.2f", sliderValue)),
                    dismissButton: .default(Text("Ок"))
                )
            }
            
            // Нижняя строка: слайдер и кнопка сброса (крестик)
            HStack(spacing: 12) {
                if sliderVisible {
                    GradientSlider(value: $sliderValue, startColor: startColor, endColor: endColor)
                        .frame(height: 44)
                        .animation(.easeInOut, value: sliderValue)
                        .transition(.opacity)
                } else {
                    ZStack() {

                        GradientOfSlider(startColor: startColor, endColor: endColor)
  
                        
                            
                        
                        Button(action: {
                            withAnimation(.easeInOut) {
                                sliderVisible = true
                            }
                        })
                        {
                            HolesOverlay(holesCount: 25)
                        }
                    }
                    .frame(height: 44)
                }
                
           //     Spacer(minLength: 10)
                
                if sliderVisible {
                    Button(action: {
                        withAnimation {
                            sliderValue = 0.5
                            sliderVisible = false
                        }
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .resizable()
                            .frame(width: 24, height: 24)
                            .foregroundColor(.red.opacity(0.7))
                            .accessibilityLabel(NSLocalizedString("sliderValueReset", comment: ""))
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                }
            }
            .padding(.horizontal)
        }
        .onAppear {
            // Обновляем значение в биндинге, если нужно
            sliderValue = sliderValue
        }
        .background(Color(UIColor.systemBackground))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.secondary.opacity(0.3), lineWidth: 1)
        )
        .padding(.horizontal, 5)
    }
}

struct SliderView_Previews: PreviewProvider {
    
    
    static var previews: some View {
        VStack(){
            EQSliderView(sliderValue: .constant(mockEmotion.intensity), sliderVisible: .constant(false))
        }
    }
}
