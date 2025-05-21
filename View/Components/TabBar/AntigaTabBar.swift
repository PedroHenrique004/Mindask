////
////  TabBar.swift
////  Primeiro_app
////
////  Created by Pedro Santos on 12/05/25.
////
//
//import SwiftUI
//
//struct AntigaTabBar: View {
//
//    @State var selectedTab: Int
//    
//    var body: some View {
//    
//            ZStack(alignment: .bottom){
//                
//                Color.black
//                    .edgesIgnoringSafeArea(.all)
//                
//                VStack{
//                    
//                    if selectedTab == 1 {
//                           Home()
//                       } else if selectedTab == 2 {
//                           Week()
//                       } else if selectedTab == 3  {
//                           Schedule()
//                       } else if selectedTab == 4 {
//                           Unlock()
//                       }
//
//                       Spacer()
//                    
//                    ZStack {
//                        Color.black
//                            .edgesIgnoringSafeArea(.all)
//                            
//
//                            
////                        HStack {
////                            
////                            Spacer()
////                            
////                            VStack {
////                                Image(systemName: "list.bullet.clipboard")
////                                    .padding(.bottom, 4)
////                                Text("Tarefas")
////                            }
////                            .foregroundStyle(selectedTab == 1 ? Color.customGreen : Color.white)
////                            .onTapGesture {
////                                selectedTab = 1
////                            }
////                            
////                            Spacer()
////                            
////                            VStack {
////                                Image(systemName: "7.square")
////                                    .padding(.bottom, 4)
////                                Text("Semana")
////                            }
////                            .foregroundStyle(selectedTab == 2 ? Color.customGreen : Color.white)
////                            .onTapGesture {
////                                selectedTab = 2
////                            }
////
////                            Spacer()
////                            
////                            VStack {
////                                Image(systemName: "book.closed")
////                                    .padding(.bottom, 4)
////                                Text("Agenda")
////                            }
////                            .foregroundStyle(selectedTab == 3 ? Color.customGreen : Color.white)
////                            .onTapGesture {
////                                selectedTab = 3
////                            }
////                            
////                            Spacer()
////                            
////                            VStack {
////                                Image(systemName: "lightbulb.max")
////                                    .padding(.bottom, 4)
////                                Text("Destravar")
////                            }
////                            .foregroundStyle(selectedTab == 4 ? Color.customGreen : Color.white)
////                            .onTapGesture {
////                                selectedTab = 1
////                            }
////                            
////                            Spacer()
////                            
////                        }
////                        .padding(.bottom, -56)
//                        
//                    }
//                    .frame(maxWidth: .infinity, maxHeight: 80)
//
//                }
//                
//            }
//        }
//}
//
//#Preview {
//    AntigaTabBar(selectedTab: 1)
//}
