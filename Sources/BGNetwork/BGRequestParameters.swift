//
//  File.swift
//  BGNetwork
//
//  Created by Om Gore on 01/03/26.
//

import Foundation

public enum BGRequestParameters {
    case body(_: [String: Any]?)
    case url(_: [String: String]?)
}
