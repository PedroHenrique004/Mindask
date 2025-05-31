//
//  TabBar.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 12/05/25.
//

import SwiftUI
import UIKit


struct TabBar: View {
    
    @State private var selectedTabIndex: Int = 1

    init() {
        UITabBar.appearance().unselectedItemTintColor = UIColor.white
        UITabBar.appearance().backgroundColor = UIColor.black
    }

    var body: some View {
        
        NavigationStack {
            
            TabView(selection: $selectedTabIndex) {
                DailyTasks(selectedTabIndex: $selectedTabIndex)
                    .tabItem {
                        Image(systemName: "list.bullet.clipboard")
                        Text("Tarefas")
                    }
                    .tag(1)
                
                WeekList()
                    .tabItem {
                        Image(systemName: "7.square")
                        Text("Semana")
                    }
                    .tag(2)
                
                CalendarView()
                    .tabItem {
                        Image(systemName: "book.closed")
                        Text("Agenda")
                    }
                    .tag(3)
                
                Unlock()
                    .tabItem {
                        Image(systemName: "lightbulb.max")
                        Text("Destravar")
                    }
                    .tag(4)
            }
            .accentColor(.customGreen)
            
        }
    }
}

#Preview {
    TabBar()
}
