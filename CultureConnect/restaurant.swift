//
//  restaurant.swift
//  MyApp
//
//  Created by Da'Veeda Fitih-Turner on 12/3/26.
//
import Foundation
import SwiftUI

struct Restaurant: Hashable {
    var name: String
    var assetName: String
    var subtitle: String
    var miles: String
    var cuisine: String
    
    static let allRestaurants: [Restaurant] = [
        Restaurant(name: "Joe Muer", assetName: "JM", subtitle: "Back To Life.", miles: "", cuisine: "Seafood"),
        Restaurant(name: "Fishbones", assetName: "FB", subtitle: "An Icon.", miles: "", cuisine: "Seafood"),
        Restaurant(name: "Cliff Bells", assetName: "CB", subtitle: "Sweet Sounds of Rebellion.", miles: "", cuisine: "American"),
        Restaurant(name: "Xochimilco", assetName: "XO", subtitle: "A Mexicantown Staple.", miles: "", cuisine: "Mexican"),
        Restaurant(name: "Lafayette Coney Island", assetName: "LC", subtitle: "Entering the Ring!", miles: "", cuisine: "American"),
        Restaurant(name: "National Coney Island", assetName: "NC", subtitle: "And on the other Side...", miles: "", cuisine: "American")
    ]
    
}

