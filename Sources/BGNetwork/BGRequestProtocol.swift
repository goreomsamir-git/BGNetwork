//
//  File.swift
//  BGNetwork
//
//  Created by Om Gore on 01/03/26.
//

import Foundation

public protocol BGRequestProtocol {
    var baseURL: URL { get }
    var path: String { get }
    var method: HTTPMethod { get }
    var headers: [String: String]? { get }
    var parameters: BGRequestParameters? { get }
}
