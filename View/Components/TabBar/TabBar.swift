//
//  TabBar2.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 12/05/25.
//

import SwiftUI
import UIKit

struct TabBar: View {
    
    @State var selectedTab: Int = 1
    
    init() {
        UITabBar.appearance().unselectedItemTintColor = UIColor.white
        UITabBar.appearance().backgroundColor = UIColor.black
    }
    
    var body: some View {
        TabView(selection: $selectedTab) {
            Home()
                .tabItem {
                    Image(systemName: "list.bullet.clipboard")
                    Text("Tarefas")
                }
                .tag(1)
            
            Week()
                .tabItem {
                    Image(systemName: "7.square")
                    Text("Semana")
                }
                .tag(2)
            
            Schedule()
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


#Preview {
    TabBar()
}
