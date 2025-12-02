//
//  SettingsView.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 19.11.2025.
//

import SwiftUI

import SwiftUI

struct SettingsView: View {
    @Environment(\.colorScheme) var colorScheme
    
    @Binding var titleOn: Bool
    @Binding var rowHeight: CGFloat
    
    // Локальное состояние для отслеживания, происходит ли сейчас изменение слайдера
    @State private var isChanging: Bool = false
    
    @State private var notificationsEnabled = true
    @State private var selectedTheme = 0
    @State private var volume: Double = 0.5

  //  let themes = ["Light", "Dark", "System"]

    var body: some View {
  //      NavigationView {
            Form {
                Section(header: Text("General")) {
                    Toggle(isOn: $notificationsEnabled) {
                        Text("Enable Notifications")
                    }
                    
                    Text(colorScheme == .light ? "Light Theme enabled" : "Dark Theme enabled")

//                    Picker(selection: $selectedTheme, label: Text("App Theme")) {
//                        ForEach(0..<themes.count, id: \.self) { index in
//                            Text(themes[index]).tag(index)
//                        }
//                    }
                }
                

                            Section(header: Text("Title options")) {
                                Toggle("Show Title", isOn: $titleOn)
                                // Если переключатель включён, показываем поясняющий текст
                                if titleOn {
                                    Text("Title enabled")
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                            }

                Section(header: Text("InfoRow Height")) {
                               VStack(alignment: .leading, spacing: 10) {
                                   Text("Adjust the height of InfoRow:")
                                   
                                   Slider(
                                       value: $rowHeight,
                                       in: 50...150,
                                       onEditingChanged: { editing in
                                           // При начале и окончании изменения обновляем флаг isChanging
                                           isChanging = editing
                                       }
                                   )
                                   
                                   // Текущие значение высоты в числовом формате
                                   Text(String(format: "Current height: %.0f", rowHeight))
                                       .font(.caption)
                                       .foregroundColor(.secondary)
                                   
                                   // Во время изменения показываем превью строки с текущей высотой
                                   if isChanging {
                                       let post =  Post(title: "SwiftUI Basics",
                                                        description: "Learn the fundamentals of SwiftUI, Apple's declarative UI framework.",
                                                        image: Image("1"))
                                       InfoRow(post: post, height: rowHeight)
                                           .transition(.opacity) // Плавное появление/исчезновение
                                   }
                               }
                               .animation(.easeInOut, value: isChanging) // Анимация для изменения превью
                           }
            }
            .navigationTitle("Settings")
        }
//   }
}

struct SettingsView_Previews: PreviewProvider {
    
    static var previews: some View {
        SettingsView(titleOn: .constant(false), rowHeight: .constant(50))
    }
}
