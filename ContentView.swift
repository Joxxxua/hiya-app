//
//  ContentView.swift
//  Hiya
//
//  Created by João Pedro de Souza Silva Rodrigues on 24/03/26.
//

import SwiftUI
import FoundationModels

struct ContentView: View {
    private var largeLanguageModel = SystemLanguageModel.default
    
    @State private var response: String = ""
    
    var body: some View {
        VStack {
            switch largeLanguageModel.availability {
            case .available:
                Text(response)
            case .unavailable(.deviceNotEligible):
                Text("Your device isn't elegible for Apple Intelligence")
            case .unavailable(.appleIntelligenceNotEnabled):
                Text("Please enabled Apple Intelligence")
            case .unavailable(.modelNotReady):
                Text("The AI model is not ready.")
            case .unavailable(_):
                Text("The AI feature is unavailable for an unkown reason")
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
