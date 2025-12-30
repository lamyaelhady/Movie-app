//
//  EndPoints.swift
//  FinalProject-Lamya
//
//  Created by lamia elhady on 25/12/2024.
//
import Foundation
import Alamofire

enum APIEndpoint {
    case trendingMovies
    case searchMovies(query: String)
    case nowPlaying
    case upcoming
    case movieDetails(movieID: Int)

    var path: String {
        switch self {
        case .trendingMovies:
            return "/trending/all/day"
        case .searchMovies(let query):
            return "/search/movie?query=\(query)"
        case .nowPlaying:
            return "/movie/now_playing"
        case .upcoming:
            return "/movie/upcoming"
        case .movieDetails(let movieID):
            return "/movie/\(movieID)"
        }
    }
}
