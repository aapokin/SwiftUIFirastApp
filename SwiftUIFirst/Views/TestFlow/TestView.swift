//
//  TestView.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 20.11.2025.
//

import SwiftUI

struct TestView: View {
    
    @State private var showAlert: Bool = false
    
    var body: some View {
        Button("Нажми на меня")  {
            showAlert.toggle()
        }
        .font(.title)
        .alert("Показать модельное окно", isPresented: $showAlert) {
            
        }
    }
}

#Preview {
    TestView()
}
