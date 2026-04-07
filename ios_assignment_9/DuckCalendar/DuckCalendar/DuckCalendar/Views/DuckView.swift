//
//  DuckView.swift
//  DuckCalendar
//
import SwiftUI

struct DuckView: View {
    let duck: Duck
    let date: Date

    var body: some View {
        VStack(spacing: 40) {
            AsyncImage(url: URL(string: duck.url)) {
                
                phase in
                
                if let image = phase.image {
                    image.resizable().scaledToFit().frame(maxHeight: 300)
                    
                } else if phase.error != nil {
                    Text("DUCK UNABLE TO LOAD")
                    
                } else {
                    ProgressView()
                    
                }
            }

            Text("YOUR DUCK FOR: \(format_date(date))")
                .font(.headline)
        }
        .padding()
    }

    func format_date(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        return formatter.string(from: date)
    }
}
