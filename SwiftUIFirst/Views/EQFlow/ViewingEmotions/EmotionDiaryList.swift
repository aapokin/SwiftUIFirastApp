//
//  EmotionDiaryList.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 12.12.2025.
//

import SwiftUI

struct EmotionDiaryList: View {
    
    @ObservedObject var viewModel: EmotionDiaryViewModel
    
    var body: some View {
        NavigationView {
            List {
                if viewModel.emotionDiary.isEmpty {
                    Text("Дневник эмоций пуст")
                        .foregroundColor(.gray)
                        .italic()
                } else {
                    ForEach(viewModel.emotionDiary) { entry in
                        VStack(alignment: .leading, spacing: 6) {
                            Text(entry.date, style: .date)
                                .font(.headline)
                            Text(entry.date, style: .time)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            
                            HStack {
                                ForEach(entry.emotions, id: \.emotion) { emotion in
                                    VStack {
                                        Text(emotion.emotion.rawValue.capitalized)
                                            .font(.subheadline)
                                            .bold()
                                        Text(String(format: "%.2f", emotion.intensity))
                                            .font(.caption)
                                            .foregroundColor(.secondary)
                                    }
                                    .padding(6)
                                    .background(
                                        LinearGradient(
                                            colors: emotion.emotion.gradientColors,
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .cornerRadius(8)
                                    .foregroundColor(.white)
                                }
                            }
                            
                            if !entry.description.isEmpty {
                                Text(entry.description)
                                    .font(.body)
                                    .padding(.top, 4)
                            }
                        }
                        .padding(.vertical, 8)
                    }
                    .onDelete(perform: deleteEntries)
                }
            }
            .navigationTitle("Дневник эмоций")
            .toolbar {
                EditButton()
            }
        }
    }
    
    private func deleteEntries(at offsets: IndexSet) {
        for index in offsets {
            let entry = viewModel.emotionDiary[index]
            viewModel.deleteEntry(id: entry.id)
        }
    }
}

#Preview {
    EmotionDiaryList(viewModel: EmotionDiaryViewModel())
}
