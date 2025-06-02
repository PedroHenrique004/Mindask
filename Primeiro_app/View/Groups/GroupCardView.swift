//
//  GroupCardView.swift
//  Primeiro_app
//
//  Created by Pedro Santos on XX/XX/25
//

import SwiftUI

struct GroupCardView: View {
    
    var group: GroupModel
    var onDelete: () -> Void

    @State private var showDeleteAlert = false
    @State private var showEditSheet = false
    @State private var showGroupView = false 

    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            
            VStack(alignment: .leading) {
                
                HStack {
                    Text("\(group.name)")
                        .foregroundStyle(.white)
                    
                    Spacer()
                    
                    HStack(spacing: 16) {
//                        Button(action: {
//                            showEditSheet = true
//                        }) {
//                            Image(systemName: "pencil")
//                                .foregroundStyle(.white)
//                        }

                        Button(action: {
                            showDeleteAlert = true
                        }) {
                            Image(systemName: "trash")
                                .foregroundStyle(.white)
                        }
                    }
                }
                .padding(.top, 16)
                
                Rectangle()
                    .frame(height: 1)
                    .foregroundColor(.white.opacity(0.3))
                
                Text("\(group.details)")
                    .foregroundStyle(.white)
                    .font(.caption)
                    .padding(.top, 8)
                
                HStack {
                    ForEach(WeekDay.allCases, id: \.self) { day in
                        Spacer()
                        
                        ZStack {
                            Circle()
                                .frame(width: 32, height: 32)
                                .foregroundColor(
                                    group.scheduledDays.contains(day) ?
                                    Color.customGreen : Color.customGray
                                )
                                .overlay(
                                    Circle()
                                        .stroke(Color.white, lineWidth: 1)
                                )
                            
                            Text(day.shortSymbol)
                                .foregroundStyle(.white)
                                .font(.caption)
                        }
                        
                        Spacer()
                    }
                }
                .padding(.top, 8)
                
                Image(systemName: "repeat")
                    .foregroundStyle(.white)
                    .padding(.top, 16)
                    .padding(.bottom, 16)
            }
            .padding(.horizontal, 16)
            .background(Color.customGray)
            .cornerRadius(12)
            .alert("Tem certeza que deseja excluir este grupo?", isPresented: $showDeleteAlert) {
                Button("Cancelar", role: .cancel) { }
                Button("Excluir", role: .destructive) {
                    onDelete()
                }
            } message: {
                Text("TODAS as tarefas desse grupo serão excluídas também")
            }
            .sheet(isPresented: $showEditSheet) {
                EditGroup(
                    group: group,
                    showEditGroup: $showEditSheet,
                    showGroupView: $showGroupView
                )
                .presentationDragIndicator(.visible)
            }
        }
    }
}
