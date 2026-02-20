//
//  ContentView.swift
//  Learning iOS Development
//
//  Created by Matthew Kormasela on 20/02/26.
//

import SwiftUI

/**
 Xcode Usefull Command
 CMD + Option + Enter = toggle the preview/canvas
 CMD + Option + P = Refresh the preview
 CMD + Shift + L = Open library
 CTRL + M = Format to multiple lines
 CMD + Shift + 1 = To open Xcode create project window
 */

/**
    ContentView will conform View portocol. A protocol will have some requirement,
    for this View protocl we have to define a variable called body  that will behave as View component
 */
struct ContentView: View {
    // This one required because we use View protocol
    var body: some View {
        // To define layout that usually used for background color
        // It will make an effect like position absolute in CSS, but it's just a Stack than usually used for showing background color
        ZStack {
            // Background Color
            // Color.blue.opacity(0.4).ignoresSafeArea()
            
            // Linear Gradient as background
            LinearGradient(
                colors: [
                    Color.blue,
                    Color.cyan.opacity(
                        0.5
                    ),
                    Color.indigo
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ).ignoresSafeArea() // to make the ZStack take entire screen from status bar to the very bottom on screen
            
            // to define Vertical layout, we do have HStack too for horizontal layout
            VStack {
                Image(systemName: "person.fill")
                    .imageScale(.large) // this one called as modifier
                    .foregroundStyle(.yellow) // modifier to change image color
                Text("こんばんは, Xcode!")
                    .font(.largeTitle) // modifier to set font size
                    .fontWeight(.thin) // modifier to set font weight
                    .foregroundStyle(.white) // modifier to change text color
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
