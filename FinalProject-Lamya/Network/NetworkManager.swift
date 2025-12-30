//
//  NetworkManager.swift
//  FinalProject-Lamya
//
//  Created by lamia elhady on 25/12/2024.
//

import Foundation
import Alamofire

class NetworkManager {
    
    static let shared = NetworkManager()
    private let baseURL = "https://api.themoviedb.org/3"
    private let token = "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJkMGY2ODdlYTM3NmJiM2U1ZjQxOGQ3NTI3NmRiOWExMCIsIm5iZiI6MTczMjg4MjY5Ni4yMjc2MDk2LCJzdWIiOiI2MTE2ZWE2OTg3ZjNmMjAwMmMyYWYwZDAiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.v-VYvYH74FdlAzVsFGWZ7EalpLfy4rC2Jk4Rv9bxA3g"
    
    private init() {}
    
    func request(endpoint: APIEndpoint, completion: @escaping (Swift.Result<Data, Error>) -> Void) {
        
        let url = baseURL + endpoint.path
        let headers: HTTPHeaders = ["Authorization": "Bearer \(token)"]
        
        AF.request(url, method: .get, headers: headers).responseData { response in
            switch response.result {
            case .success(let data):
                completion(.success(data))
            case .failure(let error):
                completion(.failure(error))
            }
        }
    }
}
