//
//  About.swift
//  CultureConnect
//
//  Created by Da'Veeda Fitih-Turner on 12/10/26.
//

import SwiftUI
import Playgrounds

struct About: Identifiable, Hashable, View {
  
    let id = UUID()
    let title: String
    let bio: String

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.title2)
                .bold()
            Text(bio)
                .font(.body)
                .lineSpacing(4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
    }
}

let aboutInfo: [About] = [
    About(
        title: "Lafayette Coney Island",
        bio: "A Coney Island is a type of restaurant found primarily in the northern United States, especially in Michigan.Coney Island restaurants serve a distinctive menu centered around Coney Island hot dogs, Greek-American dishes, and traditional diner fare. Lafayette Coney Island is a historic downtown Detroit hot dog diner famous for its classic Detroit-style Coney dogs and its century-long sibling rivalry with American Coney Island right next door. They serve natural-casing beef hot dogs topped with beanless meat chili, diced onions, and yellow mustard in a cramped, old-school diner setting. Brothers Constantine William (Bill) Keros  and (Gust) Keros emigrated from Greece and built their business around feeding downtown Detroiters and autoworkers. While the term Coney Island was popularized by Greek immigrants who passed through New York before heading to the Midwest, Detroit became a major hub for the style. Accounts of the exact timeline vary—some stories point to roots as early as 1914 or 1917 with Gust starting a hot dog cart/spot before Bill opened Lafayette next door around 1924. Fans still debate which spot is better like a sports rivalry."),
    About(
        title: "Xochimilco",
        bio: "Xochimilco Restaurant in Detroit's Mexicantown began as a humble bar and pool room on Bagley Street before growing into a longtime neighborhood anchor. Rudy and Sally Morales owned quote on quote Xochi's for years, living upstairs with their family while running the spot and helping shape the growth of Southwest Detroit's Mexican community. As it expanded from a hole-in-the-wall bar and pool room into a full two-story restaurant with an upstairs bar, it helped anchor and revive the western stretch of Mexicantown along Bagley Street. Over the decades, it earned a reputation for generously sized burritos, fajitas, margaritas, and late-night dining that drew locals, families, and visitors. Like other Mexicantown staples, Xochimilco leans into Detroit's famous botana—a massive loaded platter of chips, refried beans, chorizo, cheese, avocado, tomatoes, and jalapeños—even featuring a wall of photos of pregnant patrons tied to local lore that eating it can induce labor.)"),
    About(
        title: "Amore da Roma",
        bio: "Roma Cafe, now known as Amore Da Roma began in Detroit’s Eastern Market in a building constructed by the Marazza family in 1888. It officially became Roma Cafe in 1890, serving farmers and vendors who came to the market.In 1918, John Battaglia and Morris Sossi purchased the restaurant and The Sossi family continued its ownership and operation through Hector Sossi and his daughter, Janet Belcoure on July 12, 2017, after 127 years. Belcoure said retirement was approaching and a buyer for the business could not be found. In July 2017, former Roma Cafe executive chef Guy Pelino reopened the property as Amore da Roma, aiming to carry on the restaurant’s tradition."),
    About(
        title: "Cliff Bells",
        bio: "Cliff Bell's takes its name from John Clifford Bell, born in Cincinnati in 1886, who moved to Detroit as a teenager and started out as a porter in his father's pub. After Prohibition began in 1919, he opened a string of speakeasies, including the DAC Annex, the Parisian Club, and Cliff Bell's Place. His open style drew the attention of authorities, and he was arrested in 1928 after a months-long manhunt. He later opened the Erskine Bridge Club, reportedly the first saloon with bar stools, and then the Commodore Club, which featured top acts from Hollywood and New York. In 1935 he opened quote-on-quote,the finest restaurant in America, at 2030 Park Avenue, in an Albert Kahn building. Architect Charles Agree designed it with mahogany, brass, green velvet walls, and domed ceilings covered in 12,000 sheets of gold leaf, plus then-cutting-edge air conditioning and refrigeration. Bell ran the club until he retired in 1958 and died in 1977 at age 91. The space later operated under other names, including The Winery, La Cave, and AJ's on the Park, before the last business closed in 1985 and the building sat empty for about 20 years. The current owners took it over in 2005, restored the art deco interior, and reopened it as Cliff Bell's in February 2006. It has since become a premier jazz club with one of the busiest stages in the country, and it also offers a top-notch food and drink program and hosts private events."),
          About(
            title: "National Coney Island",
            bio: "A Coney Island is a type of restaurant found primarily in the northern United States, especially in Michigan. Coney Island restaurants serve a distinctive menu centered around Coney Island hot dogs, Greek-American dishes, and traditional diner fare. Brothers William Bill Keros and Constantine Gust Keros, former sheepherders from the Greek village of Dara, founded the two diners to serve hot dogs to autoworkers. Each restaurant boasts it opened first, with American Coney staking a claim to a 1917 founding, Lafayette Coney to 1914. But city directories tell a different story than family and business oral history: the Coney Detroit authors say the brothers opened Lafayette Coney together in 1923, and Gust Keros.American Coney Island serves natural-casing beef hot dogs topped with beanless meat chili, diced onions, and yellow mustard in a cramped, old-school diner setting. Accounts of the exact timeline vary—some stories point to roots as early as 1914 or 1917 with Gust starting a hot dog cart/spot before Bill opened Lafayette next door around 1924."),
    About(
        title: "Joe Muer",
        bio: "The Muer legacy began in 1929 when Joe Muer I was a cigar producer by trade and decided to open a small oyster bar on Gratiot Avenue in Detroit, with seven tables and five employees. As the eatery gained in popularity, he decided to scale back his cigar operation to expand the restaurant. The restaurant continued to grow. The walls of the old oyster bar were blown out, the establishment expanded, and by the 1950s Joe Muer Seafood had become Detroit’s premier dining destination and was renowned nationwide. When Joe Muer I passed away, he left the restaurant to his son, Joe Muer II, who then passed it on to his two sons, Joe Muer III and Chuck, who kept the restaurant flourishing for many decades. Unfortunately, as Detroit’s population began to decline in the 1970s and ’80s, fewer people were coming back into the city. In 1998, Joe Muer Seafood closed. In 2005, Joe Vicari, a highly successful restaurateur in Michigan known for Andiamo Italian restaurants (est. in 1989), had an idea to bring the iconic Joe Muer Seafood restaurant back to the city of Detroit. He had met Joe Muer several times through the years and decided to reach out to him to see if he would like to reopen his storied restaurant. At that time, Joe Muer had retired and did not especially want to return to the restaurant business. The two men discussed the concept of Joe Vicari opening a new Joe Muer restaurant because Vicari so respected the Joe Muer Seafood brand and felt this reemergence would be great for the restaurant business and great for the city of Detroit. This new Joe Muer Seafood restaurant would be a new world-class restaurant that served the finest and freshest seafood delicacies in an atmosphere of refinement and sophistication, exactly where the older restaurant had left off. They came to an agreement and Joe Vicari bought the Joe Muer name and all its intellectual properties and recipes. In 2011, with the blessing of Joe Muer III, the rebirth of Joe Muer Seafood opened in downtown Detroit’s Renaissance Center.")
    ]
              





#Preview{
    About(title:"HI", bio: "THIS IS IT")
}

//an array, for each loop through them, custom struct to bundle the properties together
