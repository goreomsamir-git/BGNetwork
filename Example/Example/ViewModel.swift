//
//  ViewModel.swift
//  Example
//
//  Created by Om Gore on 01/03/26.
//

import Foundation
import BGNetwork
import Combine

class ViewModel {
    private var cancellables = Set<AnyCancellable>()
    
    func makeRequest() {
        // https://jsonplaceholder.typicode.com/posts
        guard let url = URL(string: "https://jsonplaceholder.typicode.com") else {
            return
        }
        let builder = BGRequestBuilder(baseURL: url, path: "/postsed")
        builder.set(method: .get)
        let network = BGNetwork()
        do {
            let response = try network.makeRequest(with: builder, type: [WelcomeElement].self)
            response.sink { completion in
                switch completion {
                case .finished:
                    print("****** finished")
                case .failure(let error):
                    print("****** error \(error)")
                    
                }
            } receiveValue: { value in
                print("********** \(value)")
            }
            .store(in: &cancellables)
        } catch {
            print("****** Error: \(error)")
        }
    }
}
