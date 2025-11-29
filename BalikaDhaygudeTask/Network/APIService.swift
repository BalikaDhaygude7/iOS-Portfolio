//
//  APIService.swift
//  HoldingApp
//
//  Created by Balika Dhaygude on 27/11/25.
//

import Foundation


final class APIService {
    private let cacheURL = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
        .appendingPathComponent("holdings.json")
    
    func fetchHoldings(completion: @escaping (Result<[Holding], Error>) -> Void) {
        guard let url = URL(string: "https://35dee773a9ec441e9f38d5fc249406ce.api.mockbin.io/") else {
            completion(.success([]))
            return
        }

        URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            if let data = data {
                print("Raw JSON:", String(data: data, encoding: .utf8) ?? "nil")
                do {
                    let result = try JSONDecoder().decode(HoldingResponse.self, from: data)
                    completion(.success(result.data.userHolding))
                } catch {
                    print("Decoding error:", error)
                    completion(.failure(error))
                }
            } else {
                completion(.success([]))
            }
        }.resume()
    }

}
