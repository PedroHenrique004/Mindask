//
//  WeekDay.swift
//  Primeiro_app
//
//  Created by Pedro Santos on 20/05/25.
//

import Foundation

public enum WeekDay: String, CaseIterable, Codable, Identifiable {
    case sunday = "D"
    case monday = "S"
    case tuesday = "T"
    case wednesday = "Q"
    case thursday = "Q2"
    case friday = "S2"
    case saturday = "S3"

    public var id: String { self.rawValue }

    public var shortSymbol: String {
        switch self {
        case .sunday: return "D"
        case .monday: return "S"
        case .tuesday: return "T"
        case .wednesday: return "Q"
        case .thursday: return "Q"
        case .friday: return "S"
        case .saturday: return "S"
        }
    }
}

