//
//  ContentView.swift
//  Learning iOS Development
//
//  Created by Matthew Kormasela on 20/02/26.
//

import SwiftUI

/*
 This one is a View Protocol called as Content View.
 When we have View protocol, we have to a variable
 called body and it should be View protocol as well.
 
 Useful Keyboard Shortcut :
 CMD + Option + Enter = toggle the preview/canvas
 CMD + Option + P = Refresh the preview
 CMD + Shift + L = Open library
 CTRL + M = Format to multiple lines
 CMD + Shift + 1 = To open Xcode create project window
*/
struct ContentView: View { // This one ContentView as View Protocol
    // We should have this variable, body as View protocol requirement
    var body: some View {
        /*
            This one VStack for layouting.
            We do have VStack, HStack and ZStack.
         
            VStack = The content items will be vertical
            HStack = The content items will be horizontal
            ZStack = The content will be overlap,this one usually use to define background color
        */
        ZStack {
            // Define background color
            /*Color
                .blue
                .ignoresSafeArea()*/ // to make the background is full screen
            
            
            // Define Linear Gradient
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
                // Image is a View
                Image(systemName: "person.fill") // person.fill is SF Symbols we can get it from Library using command CMD + Shift + L
                    .imageScale(.large) // this one called modifier
                    .foregroundStyle(.yellow)
                // Image is a View
                Text("Hello, 世界!")
                    .font(.largeTitle) // this one called modifier to set font size
                    .fontWeight(.thin) // this on called modifier to set font weight
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
