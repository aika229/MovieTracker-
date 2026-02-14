//
//  HomeView.swift
//  MovieTrackerApp
//
//  Created by MacBook on 08.02.2026.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var movieListVM: MovieListViewModel

    var body: some View {
        NavigationStack {
            VStack {
                Text("Track Your 🎬")
                    .font(.largeTitle)
                    .bold()
                    .padding(.top)

                Image("home_banner")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 180)
                    .cornerRadius(10)
                    .padding()

                Text("List")
                    .font(.title2)
                    .bold()
                    .padding(.horizontal, 10)
                    .frame(maxWidth: .infinity, alignment: .leading)

                MovieListView()
            }
        }
    }
}

#Preview {
    HomeView()
}
