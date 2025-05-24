//
//  ContentView.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 09/05/25.
//

import SwiftUI
import UIKit

struct DailyTasks: View {

    @State var activePage: String = "Tarefas"
    var pages: [String] = ["Tarefas", "Reflita sobre o seu dia"]
    @State var activePageIndex: Int = 0

    @Binding var selectedTabIndex: Int
    @State var isPresented: Bool = false
    @State var showAddTask = false

    var referenceDate: Date

    init(selectedTabIndex: Binding<Int>, referenceDate: Date = Date()) {
        self._selectedTabIndex = selectedTabIndex
        self.referenceDate = referenceDate

        // Customização do UISegmentedControl
        UISegmentedControl.appearance().backgroundColor = .customGray
        UISegmentedControl.appearance().selectedSegmentTintColor = .customGreen
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor.white], for: .normal)
    }

    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)

            NavigationStack {
                VStack(spacing: 0) {

                    ZStack(alignment: .topLeading) {
                        VStack(alignment: .leading) {
                            TodayDate(referenceDate: referenceDate)
                            CustomPicker(activePage: $activePage, pages: pages)

                            Group {
                                if activePage == "Tarefas" {
                                    TasksView(referenceDate: referenceDate)
                                }
                                else
                                {
                                    if referenceDate > Date() {
                                        CustomAlert(
                                            isPresented: $isPresented,
                                            iconName: "questionmark",
                                            message: "Você não pode refletir sobre um dia que ainda não passou!",
                                            closeButtonText: "Voltar",
                                            onClose: {
                                                activePage = "Tarefas"
                                            }
                                        )
                                    }
                                    else {
                                        Reflection()
                                    }
                                    
//                                    Reflection()
                                }
                            }
                        }
                    }
                    .fullScreenCover(isPresented: $showAddTask) {
                        NavigationStack {
                            NewTask(showAddTask: $showAddTask, isPresented: isPresented)
                        }
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .navigation) {
                        Text(toolbarMessage)
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                    }

                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: {
                            showAddTask = true
                        }) {
                            Image(systemName: "plus")
                                .foregroundStyle(.white)
                                .fontWeight(.bold)
                        }
                    }
                }
            }
        }
    }

    // Mensagem com base na tab selecionada
    var toolbarMessage: String {
        switch selectedTabIndex {
        case 1:
            return "Tarefas"
        case 2:
            return "Planeje sua semana"
        case 3:
            return "Organize sua agenda"
        case 4:
            return "Destrave seu potencial"
        default:
            return "Bem-vindo"
        }
    }
}



#Preview {
    let calendar = Calendar.current
    var components = DateComponents()
    components.year = 2025
    components.month = 5
    components.day = 31
    let futureDate = calendar.date(from: components) ?? Date()

    return DailyTasks(selectedTabIndex: .constant(1), referenceDate: futureDate)
}
