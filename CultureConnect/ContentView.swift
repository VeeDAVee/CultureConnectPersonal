import SwiftUI
import Playgrounds

struct ContentView: View {
    @Environment(\.colorScheme) var colorScheme
    let maincuisine: [Cuisine] = [
            Cuisine(name: "Seafood", assetName: "seafood", subtitle: ""),
            Cuisine(name: "American", assetName: "american", subtitle: ""),
            Cuisine(name: "Mexican", assetName: "hispanic", subtitle: "")
    ]
        
    //Comment from Mentor 
    
    var body: some View {
        NavigationStack{
                VStack {
            
                    Text("Welcome to")
                        .font(.largeTitle)
                        .padding(EdgeInsets(top: 20, leading: 0, bottom: 0, trailing: 170))
                    HStack{
                        Image("icon")
                            .resizable()
                            .frame(width: 40, height: 40)
                            .padding(EdgeInsets(top:0, leading: 0, bottom: 0, trailing: 70))
                        
                            
                        
                        Text("Culture Connect")
                            .font(.largeTitle)
                            .padding(EdgeInsets(top: 0, leading: -40, bottom: 2, trailing: 0))
                    }
                    
                    Text("Choose the cuisine, connect with the story.")
                        .padding(EdgeInsets(top: 0, leading: 0, bottom: 10, trailing: 20))
                    
                    
                    ScrollView(.vertical) {
                        VStack {
                            ForEach(maincuisine, id: \.self)
                            { Cuisine in
                                NavigationLink {
                                    RestaurantOptions(cuisine: Cuisine)
                                } label: {
                                    CuisineTile(cuisine: Cuisine)
                                }
                            }
                        }
                    }
                    
                    
                }
            }
        }
    }


#Preview {
    ContentView()
}


