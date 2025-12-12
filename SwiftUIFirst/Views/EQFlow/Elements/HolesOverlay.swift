//
//  HolesOverlay.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 10.12.2025.
//


import SwiftUI

struct HolesOverlay: View {
    let holesCount: Int
    let holeSize: CGSize = Constants.holeSize
    
    var body: some View {
        GeometryReader { geometry in
            // Основной прямоугольник, который будет затемнён
            Rectangle()
                .fill(Color(UIColor.systemBackground).opacity(1))
//                .overlay(
//                    Rectangle()
//                        .stroke(Color.secondary.opacity(0.3), lineWidth: 1)
//                        .cornerRadius(5)
//                )
                .compositingGroup() // Включаем группу композитинга
                .mask(
                    ZStack {

                        Rectangle()
                       
                        
                        // Отверстия — прозрачные круги, которые "вырезают" из маски
                        ForEach(0..<holesCount, id: \.self) { index in
                            Rectangle()
                                .cornerRadius(3)
                                .frame(width: holeSize.width / 2, height: holeSize.height)
                                .offset(x: geometry.size.width / 2 - holeOffsetX(totalWidth: geometry.size.width, index: index),
                                        y: geometry.size.height / 2 - holeSize.height)
                                
                                .blendMode(.destinationOut) // Вырезаем отверстия
                        }
                    }
                )
        }

    }
    
    // Функция для вычисления горизонтального смещения отверстий равномерно по ширине
    private func holeOffsetX(totalWidth: CGFloat, index: Int) -> CGFloat {
        guard holesCount > 1 else {
            // Если отверстие одно — центрируем по середине
            return totalWidth / 2
        }
        
        // Левая и правая границы для центров отверстий с учётом половины ширины отверстия
        let leftEdge = holeSize.width / 2
        let rightEdge = totalWidth - holeSize.width / 2
        
        // Расстояние между центрами отверстий
        let spacing = (rightEdge - leftEdge) / CGFloat(holesCount - 1)
        
        // Позиция центра отверстия
        print(leftEdge + CGFloat(index) * spacing)
        return leftEdge + CGFloat(index) * spacing
    }
}

struct HolesView: View {
    let holesCount = 20
    
    var body: some View {
        ZStack {
            // Градиентная полоса
            RoundedRectangle(cornerRadius: 7)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [.blue, .purple]),
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .frame(height: 44)
            
            // Прямоугольник с прозрачными отверстиями поверх
            HolesOverlay(holesCount: holesCount)
                .frame(height: 44)
        }
        .padding()
//        .background(Color.gray.opacity(0.7))
    }
}


struct HolesView_preview: PreviewProvider {
    static var previews: some View {
        VStack(){
            HolesView()
        }
    }
}
