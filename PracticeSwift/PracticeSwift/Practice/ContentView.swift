//
//  ContentView.swift
//  PracticeSwift
//
//  Created by prk on 06/09/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        Text("Coffe Shop").foregroundColor(.red)
//        Text(/*@START_MENU_TOKEN@*/"Placeholder"/*@END_MENU_TOKEN@*/)
//        Text("This is a multi-line text example. It will wrap onto the next line if the text is too long to fit in one line.").foregroundColor(.pink).font(.largeTitle).lineLimit(nil).padding(30)

        
        Image("kopi01")
        .resizable()
        .aspectRatio(contentMode: .fit)
        .frame(width: 200, height: 200)
        .cornerRadius(20)
        .shadow(radius: 10)
        .onTapGesture {
            print("Local image tapped")
        }
        
        NavigationStack {
            List {
                NavigationLink(destination: HomePage()) {
                    Text("go page one")
                }
                NavigationLink(destination: pageTwo()) {
                    Text("go page two")
                }
            }
        }
        
        
//            TabView {
//                pageOne().tabItem { Label(/*@START_MENU_TOKEN@*/"Label"/*@END_MENU_TOKEN@*/, systemImage: "house.fill") }.tag(1)
//                pageTwo().tabItem {Label(/*@START_MENU_TOKEN@*/"Label"/*@END_MENU_TOKEN@*/, systemImage: /*@START_MENU_TOKEN@*/"42.circle"/*@END_MENU_TOKEN@*/)}.tag(2)
//            }


                }
            }
//            }
//        }
//    }
//}

#Preview {
    ContentView()
}
