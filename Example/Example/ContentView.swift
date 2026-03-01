//
//  ContentView.swift
//  Example
//
//  Created by Om Gore on 28/02/26.
//

import SwiftUI
import SwiftData


struct ContentView: View {
    private var viewModel = ViewModel()
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]

    var body: some View {
        NavigationSplitView {
            VStack {
             Text("Hello World")
            }
            .onAppear {
                viewModel.makeRequest()
            }
        } detail: {
            Text("Select an item")
        }
    }

    
}

struct WelcomeElement: Codable {
    let userId: Int
    let id: Int
    let title: String
    let body: String
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
