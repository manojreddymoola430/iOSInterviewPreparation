//
//  NetworkManager.swift
//  RickAndMortyBootCamp
//
//  Created by Manoj Reddy on 12/1/26.
//

import Foundation

struct APIFailureResponse:Codable
{
    let message:String
}
enum NetworkError:Error {
    case invalidURL
    case invalidResponse
    case anErrorOccured(statusCode:Int,message:APIFailureResponse)
    case invalidParsing
}

//for learning purpose lets implement all 2 major types of data fetching machanisms
// 1. data(from:URL) - used for simple API calls as no HTTP headers changes
// 2. data(for:URLRequest) - used for passing custom headers or body
// the same way we have dataWithTask - url and urlRequest
protocol NetworkManagerProtocol
{
    func fetch<T:Decodable>(url:String) async throws -> T
    func fetchWithURLRequest<T:Decodable>(urlRequest:URLRequest) async throws -> T
}

struct NetworkManager:NetworkManagerProtocol
{
    func fetchWithURLRequest<T>(urlRequest: URLRequest) async throws -> T where T : Decodable {
        let (data, response) = try await URLSession.shared.data(for: urlRequest)
        guard let httpResponse = response as? HTTPURLResponse else {
            throw NetworkError.invalidResponse
        }
        guard (200...299).contains(httpResponse.statusCode) else
        {
            //this means we received 400 or 500 etc error cases
            let decodeData = try JSONDecoder().decode(APIFailureResponse.self, from: data)
            //we need to see if we can add an extra deocde failure check here by adding do, catch
            throw NetworkError.anErrorOccured(statusCode: httpResponse.statusCode, message: decodeData)
        }
        
        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw NetworkError.invalidParsing
        }
        
        
    }
    
    func fetch<T>(url: String) async throws -> T where T : Decodable {
        guard let urlString = URL(string: url) else { throw NetworkError.invalidURL}
        let (data, response) = try await URLSession.shared.data(from: urlString)
        guard let validResponse = response as? HTTPURLResponse else { throw NetworkError.invalidResponse}
        guard (200...299).contains(validResponse.statusCode) else {
            let failureResponse = try JSONDecoder().decode(APIFailureResponse.self, from:data)
            throw NetworkError.anErrorOccured(statusCode: validResponse.statusCode, message:failureResponse )
        }
        do{
            let response = try JSONDecoder().decode(T.self, from:data)
            return response
        }catch
        {
            throw NetworkError.invalidParsing
        }
        
    }
    
}
