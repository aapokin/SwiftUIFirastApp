//
//  ContentView.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 17.11.2025.
//

import SwiftUI

struct ContentView: View {
    
    // сохраняем в UserDefaults значени выбора таб контроллера
    @AppStorage("tab") private var selection = 1
    
    @AppStorage("titleOn") private var titleOn: Bool = true
    
    @State private var rowHeight: CGFloat = 50
    
    var body: some View {
            TabView(selection: $selection) {
                InfoView(titleOn: titleOn, rowHeight: rowHeight)
                    .tabItem {
                        Label("Info", systemImage: "book.circle")
                    }
                    .badge(1)
                    .tag(1) // Явно задаём тег
                
                HelloView()
                    .tabItem {
                        Label("Hello", systemImage: "hand.wave")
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
                
                TestView()
                    .tabItem {
                        Label("Разные штучки", systemImage: "exclamationmark.square")
                    }
                    .tag(5) // Явно задаём тег
            }
        
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
