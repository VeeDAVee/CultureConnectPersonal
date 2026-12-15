//
//  StoryView.swift
//  CultureConnect
//
//  Created by Da'Veeda Fitih-Turner on 12/8/26.
//

import SwiftUI

struct StoryView: View {
    @State var restaurant: Restaurant
    @State var storyLine: String = ""
    @Environment(\.colorScheme) var colorScheme
    
    let story: [About] = [
        About(title: "Lafayette Coney Island", bio: "info"),
   
        ]
    
    var body: some View {
        
        NavigationStack{
            ZStack(alignment: .top) {
              
                Color(colorScheme == .light ? .white : .black)
                    .ignoresSafeArea()
                
                Image(restaurant.assetName)
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity, minHeight: 280, maxHeight: 280)
                    .clipped()
                
                ScrollView(.vertical) {
                    VStack(spacing: 0) {
                        Color.clear
                            .frame(height: 280)
//                        Image(restaurant.assetName)
//                            .resizable()
//                            .scaledToFill()
//                            .frame(height: 280)
//                            .clipped()
//                            .ignoresSafeArea(edges: .top)
                        
                        ZStack(){
                            
                            
                            VStack(alignment: .leading) {
                                
                                Text(restaurant.cuisine)
                                    .font(.title3)
                                    .font(.caption.bold())
                                    .padding(.horizontal, 25)
                                    .padding(.vertical, 6)
                                    .background(colorScheme == .light ? .black : .white, in: Capsule())
                                    .foregroundStyle(colorScheme == .light ? .white : .black)
                                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                                    .padding()
                                
                                
                                Text(restaurant.name)
                                    .font(.title)
                                    .bold()
                                    .padding(.horizontal, 30)
                                    .padding(.vertical,12)
                                    .background(.red, in: Capsule())
                                    .foregroundStyle(colorScheme == .light ? .black : .white)
                                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottomLeading)
                                    .padding()
                                
                                
                                if let about = aboutInfo.first(where: { $0.title == restaurant.name }) {
                                    Text(about.bio)
                                        .font(.body)
                                        .lineSpacing(4)
                                        .foregroundStyle(colorScheme == .light ? .black : .white)
                                } else {
                                    Text("Story coming soon.")
                                        .foregroundStyle(.secondary)
                                        .padding()
                                }
                                
                                InfoBoxView()
                                
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(
                                        Color.primary,
                                        in: UnevenRoundedRectangle(topLeadingRadius: 24,
                                                                   topTrailingRadius: 24)
                                    )
                                    .padding(.top, -2)
                                // slides the panel up over the photo
                            }
                        }
                        .ignoresSafeArea(edges: .top)
                        .padding()
                        .background(Color(colorScheme == .light ? .white : .black))
                        
                    }
                 
                    
                }
            }
        }
    }
}
                
   
#Preview{
    StoryView(restaurant: Restaurant(name: "Joe Muer Seafood", assetName: "Joe Muer", subtitle: "", miles: "", cuisine: "Seafood") )
}
