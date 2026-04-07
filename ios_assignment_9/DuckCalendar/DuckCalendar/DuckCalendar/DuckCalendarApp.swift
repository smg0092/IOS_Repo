//
//  DuckCalendarApp.swift
//  DuckCalendar
//
import SwiftUI

@main
struct DuckCalendarApp: App {
    @StateObject private var viewModel = DuckViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
        }
    }
}
