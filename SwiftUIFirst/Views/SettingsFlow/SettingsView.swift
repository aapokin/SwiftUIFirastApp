//
//  SettingsView.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 19.11.2025.
//

import SwiftUI

import SwiftUI

struct SettingsView: View {
    @State private var notificationsEnabled = true
    @State private var selectedTheme = 0
    @State private var volume: Double = 0.5

    let themes = ["Light", "Dark", "System"]

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("General")) {
                    Toggle(isOn: $notificationsEnabled) {
                        Text("Enable Notifications")
                    }

                    Picker(selection: $selectedTheme, label: Text("App Theme")) {
                        ForEach(0..<themes.count, id: \.self) { index in
                            Text(themes[index]).tag(index)
                        }
                    }
                }

                Section(header: Text("Sound")) {
                    VStack(alignment: .leading) {
                        Text("Volume")
                        Slider(value: $volume, in: 0...1)
                    }
                }
            }
            .navigationTitle("Settings")
        }
    }
}

struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
    }
}
