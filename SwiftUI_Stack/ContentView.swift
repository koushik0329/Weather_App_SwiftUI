//
//  ContentView.swift
//  SwiftUI_Stack
//
//  Created by Koushik Reddy Kambham on 10/1/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        HStack{
            VStack() {
                Text("Swift-UI").foregroundColor(.red).bold().padding(.bottom, 200)
                Text("Swift-UI").foregroundColor(.red).bold().padding(.bottom, 200)
                Text("Swift-UI").foregroundColor(.red).bold()
            }.frame(width: 120, height: 400)
            VStack() {
                Text("Swift-UI").foregroundColor(.red).bold().padding(.bottom, 200)
                Text("Swift-UI").foregroundColor(.red).bold().padding(.bottom, 200)
                Text("Swift-UI").foregroundColor(.red).bold()
            }.frame(width: 120, height: 400)
            VStack() {
                Text("Swift-UI").foregroundColor(.red).bold().padding(.bottom, 200)
                Text("Swift-UI").foregroundColor(.red).bold().padding(.bottom, 200)
                Text("Swift-UI").foregroundColor(.red).bold()
            }.frame(width: 120, height: 400)
        }.padding(50)
    }
}

#Preview {
    ContentView()
}
