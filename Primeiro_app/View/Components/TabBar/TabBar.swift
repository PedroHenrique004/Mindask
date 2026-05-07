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
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor.black
        
        // Cor dos ícones e textos não selecionados
        appearance.stackedLayoutAppearance.normal.iconColor = UIColor.white
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.white]
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
        
        // Fallback
        UITabBar.appearance().unselectedItemTintColor = UIColor.white
    }

    var body: some View {
        
        NavigationStack {
            
            TabView(selection: $selectedTabIndex) {
                DailyTasks(selectedTabIndex: $selectedTabIndex)
                    .tabItem {
                        Image(systemName: "list.bullet.clipboard")
                        Text("TaskBar")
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
            .preferredColorScheme(.dark)
            .toolbarBackground(.black, for: .tabBar)
            .toolbarBackground(.visible, for: .tabBar)
            
        }
    }
}

#Preview {
    TabBar()
}
