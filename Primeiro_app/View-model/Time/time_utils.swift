//
//  time_utils.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 13/05/25.
//

import Foundation

struct TimeUtils {
    
    static var formattedCurrentDate: String {
        
        let calendar = Calendar.current
        let day = calendar.component(.day, from: Date())
        let month = calendar.component(.month, from: Date())
        
        return String(format: "%02d/%02d", day, month)
    }
    
    static var currentDayString: String {
        
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        formatter.locale = Locale(identifier: "pt_BR")
        
        return formatter.string(from: Date())
    }
    
    func formatDayOfWeek(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        formatter.locale = Locale(identifier: "pt_BR")
        return formatter.string(from: date)
    }

    
    func formatDate(date: Date) -> String{
        
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: date)
    }
    
    func formatDateDay(date: Date) -> String{
        
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM"
        return formatter.string(from: date)
    }
    
    func secondsToHoursMinutesSeconds(_ seconds: Int) -> String {
        let hours = seconds / 3600
        let minutes = (seconds % 3600) / 60
        let remainingSeconds = seconds % 60
        return String(format: "%02d:%02d:%02d", hours, minutes, remainingSeconds)
    }

}



    

    



