//
//  Extensions.swift
//  ExpenseTracker
//
//  Created by GEU on 12/02/26.
//
import SwiftUI
import Foundation

// Custom colors for app
extension Color {
    static let appBackground = Color("Background")
    static let appIcon = Color("Icon")
    static let appText = Color("Text")
    static let systembackground = Color(uiColor: .systemBackground)
    static let buttonBackground = Color("Button")
}

// Date formatter to pass in our date and format it to the needed style
extension DateFormatter {
    static let allNumeric: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yyyy"
        
        return formatter
    }()
}

