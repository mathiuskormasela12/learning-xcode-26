//
//  ContentView.swift
//  Learning iOS Development
//
//  Created by Matthew Kormasela on 20/02/26.
//

import SwiftUI

/**
 
 Useful Command
 CMD + Shift + Y = to toggle the console
 CMD + 0 = to toggle Apple Intelegence
 CMD + 1 = to toggle project sidebar
 
 CMD + B = to build app withoutn running it
 CMD + R = to run app
 CMD + Shift + K = to clean build folder if your code is well but the there is an error
 CMD + Shift + A = to toggle dark/light mode
 CMD + N = to create new file
 
 */

struct ContentView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color.blue,
                    Color.cyan.opacity(0.5),
                    Color.indigo
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ).ignoresSafeArea()
            
            VStack {
                Image(systemName: "figure.skateboarding")
                    .imageScale(.large)
                    .foregroundStyle(.black)
            
                Text("Welcome to iOS Development!")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center) // to set text-align center
                    
                Text("First App")
                    .font(.title)
                    .fontWeight(.thin)
                    .padding() // to set padding, it's better to not set padding manually. if you should, please use small number. the modifier order is matter
                    .background(.blue.opacity(0.8))
                
                Text("I Love to Code!")
                
                Text("Please feel free to ask questions, send requests via the course Q&A or direct message me.")
                    .bold() // to set font-weight bold
                    .foregroundStyle(.red)
                    .padding()
                    .multilineTextAlignment(.center)
                    .font(.title2)
                
                // to add image to our app, but we need to upload the image to the xcode assets in the side bar
                Image(.sunset)
                    .resizable()
                    .frame(width: 300, height: 300)
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
