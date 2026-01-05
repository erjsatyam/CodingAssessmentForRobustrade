//
//  RestClientHelper.swift
//  iOSAssignment
//
//  Created by Jyotiraditya Satyam on 03/01/26.
//

import Foundation

final class RestClientHelper {
    
    private var session: URLSession!
    
    private init() {}
    
    static let shared: RestClientHelper = {
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 60
        configuration.timeoutIntervalForResource = 60
        
        var instance = RestClientHelper()
        instance.session = URLSession(configuration: configuration, delegate: nil, delegateQueue: OperationQueue.main)
        return instance
    }()
    
    func performDataTask<T: Decodable>(with uri: String, method: HTTPMethod,
                                       responseType: T.Type,
                                       completion: @escaping (Result<T, Error>) -> Void) {
        guard let url = URL(string: uri) else {
            let failureReason = "URL invalid."
            let userInfo: [String: Any] = [
                NSLocalizedFailureReasonErrorKey: failureReason
            ]
            let error = NSError(domain: "com.assignment.error", code: 0, userInfo: userInfo)
            completion(.failure(error))
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        
        let task = session.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            let httpResponse = response as? HTTPURLResponse
            guard (200..<300).contains(httpResponse?.statusCode ?? 400) else {
                let failureReason = "Invalid HTTP status code \(httpResponse?.statusCode ?? 400)."
                let userInfo: [String: Any] = [
                    NSLocalizedFailureReasonErrorKey: failureReason
                ]
                let error = NSError(domain: "com.assignment.error", code: 0, userInfo: userInfo)
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                let failureReason = "Data was nil when it should not have been."
                let userInfo: [String: Any] = [
                    NSLocalizedFailureReasonErrorKey: failureReason
                ]
                let error = NSError(domain: "com.assignment.error", code: 0, userInfo: userInfo)
                completion(.failure(error))
                return
            }
            
            let decoder = JSONDecoder()
            do {
                let decodedData = try decoder.decode(T.self, from: data)
                completion(.success(decodedData))
            } catch {
                completion(.failure(error))
            }
        }
        
        task.resume()
    }
}

extension RestClientHelper {
    public enum HTTPMethod: String {
        
        case get = "GET"
        
        case post = "POST"
        
        case put = "PUT"
        
        case patch = "PATCH"
        
        case delete = "DELETE"
        
    }
}
