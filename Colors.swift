//
//  Colors.swift
//  MovieTrackerApp
//
//  Created by MacBook on 08.02.2026.
//

import SwiftUI

extension Color {
    
    static let appBackground = Color(.systemBackground)
    static let primaryText = Color.primary
    static let secondaryText = Color.secondary
    
    static let accent = Color.blue
    static let watched = Color.green
    static let planned = Color.orange
}
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        MovieSearchView()
            .preferredColorScheme(.light)
        MovieSearchView()
            .preferredColorScheme(.dark)
    }
}
