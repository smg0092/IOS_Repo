//
//  calendar_view.swift
//  DuckCalendar
//

import SwiftUI

struct CalendarView: View {
    @StateObject private var viewModel = DuckViewModel()

    var body: some View {
        NavigationView {
            VStack {
                build_date_picker()

                if let duck = viewModel.duck,
                   let selected_date = viewModel.selected_date {
                    build_duck_navigator(for: duck, on: selected_date)
                }
            }
            .navigationTitle("Duck of the Day")
        }
    }


    private func build_date_picker() -> some View {
        DatePicker(
            "Select a Date",
            selection: Binding(
                get: { viewModel.selected_date ?? Date() },
                set: { on_date_selection($0) }
            ),
            
            displayedComponents: [.date]
        )
        .datePickerStyle(GraphicalDatePickerStyle())
        .padding()
    }

    private func on_date_selection(_ date: Date) {
        viewModel.fetch_duck_for_date(date: date)
    }


    private func build_duck_navigator(for duck: Duck, on date: Date) -> some View {
        NavigationLink(destination: DuckView(duck: duck, date: date))
        
        {
            Text("View Duck for Selected Date")
                .padding()
                .background(Color.blue)
                .foregroundColor(Color.white)
                .cornerRadius(8)
        }
    }
    
}
