//
//  TrackedMovie.swift
//  MovieTrackerApp
//
//  Created by MacBook on 08.02.2026.
import Foundation


struct TrackedMovie: Identifiable, Codable, Equatable {
    let id: UUID
    let tmdbID: Int
    var title: String
    var overview: String
    var posterPath: String?
    var releaseDate: String?
    var status: WatchStatus
    var rating: Int
}
