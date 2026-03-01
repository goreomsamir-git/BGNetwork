//
//  File.swift
//  BGNetwork
//
//  Created by Om Gore on 01/03/26.
//

import Foundation

public protocol BGRequest {
    init(baseURL: URL, path: String)
    
    @discardableResult
    func set(method: HTTPMethod) -> Self
    
    @discardableResult
    func set(path: String) -> Self
    
    @discardableResult
    func set(headers: [String: String]?) -> Self
    
    @discardableResult
    func set(parameters: BGRequestParameters) -> Self
    
    func build() throws -> URLRequest
}
