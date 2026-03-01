//
//  File.swift
//  BGNetwork
//
//  Created by Om Gore on 01/03/26.
//

import Foundation

public enum APIError: Error {
    case urlError
    case decodingError
    case unknownError(String)
}
