//
//  DateTimeView.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 10.12.2025.
//

import SwiftUI

struct DateTimeView: View {
    
    @Binding var selectedDate: Date
    
    @State private var isDatePickerPresented = false
    @State private var isTimePickerPresented = false
    
    var body: some View {
        VStack {
            HStack(spacing: 5) {
                // Отображение текущей даты и времени в удобочитаемом формате
                Text(selectedDate, formatter: dateFormatter)
                    .font(.title2)
                    .padding()
                    .onTapGesture {
                        withAnimation {
                            isDatePickerPresented.toggle()
                        }
                    }
                
                Spacer()
                
                Text(selectedDate, formatter: timeFormatter)
                    .font(.title2)
                    .padding()
                    .onTapGesture {
                        withAnimation {
                            isTimePickerPresented.toggle()
                        }
                    }
            }
            
            // Показываем DatePicker, когда isPickerPresented == true
            if isDatePickerPresented {
                DatePicker(
                    NSLocalizedString("selectDateTimePickerComment", comment: ""),
                    selection: $selectedDate,
                    displayedComponents: [.date, .hourAndMinute]
                )
                .datePickerStyle(GraphicalDatePickerStyle())
                .padding()
            }
            
            if isTimePickerPresented {
                DatePicker(
                    NSLocalizedString("selectTimePickerComment", comment: ""),
                    selection: $selectedDate,
                    displayedComponents: [.hourAndMinute]
                )
                .datePickerStyle(GraphicalDatePickerStyle())
                .padding()
            }
        }
        .frame(maxWidth: .infinity) // Занять всю ширину экрана
        .background(Color(UIColor.systemBackground))
        .cornerRadius(Constants.cornerRadius)
//        .overlay(
//            RoundedRectangle(cornerRadius: 12)
//                .stroke(Color.secondary.opacity(0.3), lineWidth: 1)
//        )
        .padding(.horizontal, 5)
    }
    
    // Форматтеры для даты и времени

}


struct DateTimeView_Previews: PreviewProvider {
    static var previews: some View {
        DateTimeView(selectedDate: .constant(Date()))
            .padding()
            .previewLayout(.sizeThatFits)
    }
}
