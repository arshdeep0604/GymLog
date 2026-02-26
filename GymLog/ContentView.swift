//
//  ContentView.swift
//  GymLog
//
//  Created by Arshdeep Singh on 2026-02-26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack {
                Text("My Workouts")
                    .font(.largeTitle)
                NavigationLink("Start Workout"){
                    WorkoutView()
                }
            }
             
        }
    }
}

#Preview {
    ContentView()
}
struct WorkoutView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 16) {
            Text("Workout Screen")
                .font(.title)

            Text(Date.now, style: .date)

            Button("Finish Workout") {
                dismiss()
            }
        }
        .navigationTitle("Active Workout")
        .padding()
    }
}
