//
//  NetworkingManager.swift
//  MVVC
//
//  Created by Annie on 8/11/2025.
//

import Foundation
import Combine

class NetworkingManger
{
    enum NetworkingError: LocalizedError {
        
        case badURLResponse
        case noDataReturned
        case unknown
        
        var errorDescription: String? {
            print(self)
            switch self {
            case .badURLResponse: return "Bad URL Response"
            case .noDataReturned: return "No Data Returned"
            case .unknown: return "Unknown Error"
            }
        }
        
    }
    static func download(url:URL) ->AnyPublisher<Data, Error> {
    
       return URLSession.shared.dataTaskPublisher(for: url)
            .subscribe(on: DispatchQueue.global())
            .tryMap({try handleResponse(output: $0)})// Extract the data
            .receive(on: DispatchQueue.main)
            .eraseToAnyPublisher()
    }
    
    static func handleResponse(output:URLSession.DataTaskPublisher.Output) throws -> Data {
        
        let response = output.response as! HTTPURLResponse
        guard (200..<300).contains(response.statusCode) else {
            print(response.statusCode)
            throw NetworkingError.badURLResponse
        }
        return output.data
    }
    
    @MainActor
    static func handleCompletion(completion:  Subscribers.Completion<any Error>) {
        
        switch completion {
            case .finished:
                print("finished")
                break
            case .failure(let error):
            print("error" ,error)
            print(error.localizedDescription)
            
        }
    }
    
    
    

}
