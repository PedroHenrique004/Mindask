//
//  TaskDuration.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 16/05/25.
//

import SwiftUI

struct TaskDuration: View {
    @Binding var duration: TimeInterval
    
    @State private var hoursText = "0"
    @State private var minutesText = "0"
    
    var hours: Int {
        min(max(Int(hoursText) ?? 0, 0), 23)
    }
    
    var minutes: Int {
        min(max(Int(minutesText) ?? 0, 0), 59)
    }
    
    func updateDuration() {
        duration = TimeInterval(hours * 3600 + minutes * 60)
    }
    
    var body: some View {
        HStack {
            Text("Duração:")
                .foregroundColor(.white)
                .fontWeight(.bold)
                .padding(.trailing, 24)
                .padding(.trailing, -10)
            
            HStack(spacing: 1) {
                TextField("Horas", text: $hoursText)
                    .keyboardType(.numberPad)
                    .frame(width: 30)
                    .padding(6)
                    .background(Color.white.opacity(0.1))
                    .cornerRadius(6)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .onTapGesture {
                        if hoursText == "0" { hoursText = "" }
                    }
                    .onChange(of: hoursText) {
                        let filtered = hoursText.filter { $0.isNumber }
                        if filtered.isEmpty {
                            hoursText = "0"
                        } else if let intValue = Int(filtered) {
                            hoursText = String(min(intValue, 23))
                        } else {
                            hoursText = "0"
                        }
                        updateDuration()
                    }

                Text(":")
                    .foregroundColor(.white)
                    .font(.footnote)
                    .fontWeight(.bold)

                TextField("Min", text: $minutesText)
                    .keyboardType(.numberPad)
                    .frame(width: 30)
                    .padding(6)
                    .background(Color.white.opacity(0.1))
                    .cornerRadius(6)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .onTapGesture {
                        if minutesText == "0" { minutesText = "" }
                    }
                    .onChange(of: minutesText) {
                        let filtered = minutesText.filter { $0.isNumber }
                        if filtered.isEmpty {
                            minutesText = "0"
                        } else if let intValue = Int(filtered) {
                            minutesText = String(min(intValue, 59))
                        } else {
                            minutesText = "0"
                        }
                        updateDuration()
                    }

                Text("h")
                    .foregroundColor(.white)
                    .fontWeight(.bold)
            }
        }
        .onAppear {
            let totalMinutes = Int(duration / 60)
            hoursText = "\(min(totalMinutes / 60, 23))"
            minutesText = "\(min(totalMinutes % 60, 59))"
        }
        .padding(.horizontal, 24)
        .padding(.bottom, 24)
        .background(Color.black)
    }
}

#Preview {
    TaskDuration(duration: .constant(0))
}
