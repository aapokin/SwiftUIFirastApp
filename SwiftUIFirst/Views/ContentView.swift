//
//  ContentView.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 17.11.2025.
//

import SwiftUI

struct ContentView: View {
    
    @State private var currentSelection = 2 // например, по умолчанию вкладка 2 (EmotionEnterView)
    
    @StateObject private var emotionDiaryViewModel = EmotionDiaryViewModel()
    
    // сохраняем в UserDefaults значени выбора таб контроллера
    @AppStorage("tab") private var selection = 1
    
    @AppStorage("titleOn") private var titleOn: Bool = true
    
    @AppStorage("rowHeight") private var rowHeight = 50.0
    
    var body: some View {
            TabView(selection: $selection) {
                InfoView(titleOn: titleOn, rowHeight: rowHeight)
                    .tabItem {
                        Label("Info", systemImage: "book.circle")
                    }
                    .badge(1)
                    .tag(1) // Явно задаём тег
                
                EmotionEnterView(viewModel: emotionDiaryViewModel, selection: $selection, selectedDate: Date())
                    .tabItem {
                        Label("EQ", systemImage: "face.smiling")
                    }
                    .tag(2) // Явно задаём тег
                
                SettingsView(titleOn: $titleOn, rowHeight: $rowHeight)
                    .tabItem {
                        Label("Settings", systemImage: "gearshape")
                    }
                    .tag(3) // Явно задаём тег
                
                SuperHeroView()
                    .tabItem {
                        Label("SuperHero", systemImage: "map")
                    }
                    .tag(4) // Явно задаём тег
                
                EmotionDiaryList(viewModel: emotionDiaryViewModel)
                    .tabItem {
                        Label(NSLocalizedString("eqDiaryTabName", comment: ""), systemImage: "exclamationmark.square")
                    }
                    .tag(5) // Явно задаём тег
                
//Em
            }
        
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
