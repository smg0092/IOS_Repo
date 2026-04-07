//
//  DuckViewModel.swift
//  DuckCalendar
//

import Foundation

class DuckViewModel: ObservableObject {
    @Published var duck: Duck?
    @Published var selected_date: Date?

    private let duck_api = DuckAPI()

    func fetch_duck_for_date(date: Date) {
        self.selected_date = date
        duck_api.fetch_duck {
            duck in self.duck = duck
        }
    }
}
