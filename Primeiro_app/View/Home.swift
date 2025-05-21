//
//  ContentView.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 09/05/25.
//

import SwiftUI
import UIKit


extension Color {
    static let customGreen = Color(#colorLiteral(red: 0, green: 0.6258146763, blue: 0.5518010855, alpha: 1))
    static let customGray = Color(#colorLiteral(red: 0.370555222, green: 0.3705646992, blue: 0.3705595732, alpha: 1))
}

extension UIColor {
    static let customGreen = UIColor(#colorLiteral(red: 0, green: 0.6258146763, blue: 0.5518010855, alpha: 1))
    static let customGray = UIColor(#colorLiteral(red: 0.370555222, green: 0.3705646992, blue: 0.3705595732, alpha: 1))
}


struct Home: View {
    
    @State var activePage: String = "Tarefas"
    var pages: [String] = ["Tarefas", "Reflita sobre o seu dia"]
    @State var activePageIndex :Int = 0
    
    init(){
        
        UISegmentedControl.appearance().backgroundColor = .customGray
        
        UISegmentedControl.appearance().selectedSegmentTintColor = .customGreen
        
        UISegmentedControl.appearance().setTitleTextAttributes([.foregroundColor: UIColor.white], for: .normal)}
    
    var body: some View {
        
        NavigationStack {
            ZStack {
                Color.black
                    .edgesIgnoringSafeArea(.all)
                
                VStack(spacing: 0) {
                    
                    ZStack(alignment: .topLeading) {
                        VStack(alignment: .leading) {
                            
                            HStack {
    //                            Text("Não, desista")
    //                                .font(.largeTitle)
    //                                .fontWeight(.heavy)
    //                                .foregroundColor(.white)
    //                                .padding(.leading, 16)
    //                                .padding(.bottom, 4)
                                
                                Spacer()
                                
                                Image(systemName: "plus")
                                    .foregroundStyle(.white)
                                    .font(.title2)
                                    .padding(.trailing, 16)
                            }
                            
                            Text("Quarta - 07/05")
                                .foregroundStyle(.white)
                                .padding(.leading, 16)
                            
                                ZStack(alignment: .top){
                                    Color.black
                                    
                                    Picker(selection: $activePage, label: Text("Tarefas")) {
                                        ForEach(pages, id: \.self) { page in
                                            Text(page)
                                                .tag(page)
                                        }
                                        
                                    }
                                    .pickerStyle(SegmentedPickerStyle())
                                    .padding(16)
                                }
                            .frame(height: 44)
                            
                            Group {
                                
                                if activePage == "Tarefas"{
                                    Tasks()
                                }
                                else {
                                    Reflection()
                                }
                                
                            }
                        }
                    }
                }
            }
        }
        .navigationTitle("")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Text("Não, desista")
                    .font(.title)
                    .foregroundStyle(.white)
            }
        }
    }
}


#Preview {
    NavigationStack
    {
        Home()
    }
   
}
