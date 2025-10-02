//
//  ContentView.swift
//  SwiftUI_Stack
//
//  Created by Koushik Reddy Kambham on 10/1/25.
//

import SwiftUI

struct ContentView: View {
    
    let forecast: [(day: String, icon: String, temp: String)] = [
        ("Tue", "cloud.sun.bolt.fill", "74°"),
        ("Wed", "sun.max.fill", "88°"),
        ("Thu", "wind.snow", "55°"),
        ("Fri", "sunset.fill", "60°"),
        ("Sat", "snowflake", "25°")
    ]
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.blue, .white]),
                                       startPoint: .topLeading,
                                       endPoint: .bottomTrailing)
                            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Text("Cupertino, CA")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.white)
      
                Image(systemName: "cloud.sun.fill")
                    .symbolRenderingMode(.multicolor)
                    .font(.system(size: 100))
             
                Text("76°")
                    .font(.system(size: 60, weight: .bold))
                    .foregroundColor(.white)
            
                HStack(spacing: 25) {
                    ForEach(forecast, id: \.day) { day, icon, temp in
                        VStack {
                            Text(day)
                                .font(.system(size: 20, weight: .bold))
                                .foregroundColor(.white)
                            
                            Image(systemName: icon)
                                .symbolRenderingMode(.multicolor)
                                .font(.system(size: 30))
                                .padding(.bottom, 5)
                            
                            Text(temp)
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(.white)
                        }
                    }
                }
                
                Button(action: {
                    print("Change Day Time tapped")
                }) {
                    Text("Chnage Day Time")
                        .font(.system(size: 20, weight: .bold))
                        .frame(width: 220, height: 50)
                        .background(Color.white)
                        .foregroundColor(.blue)
                        .cornerRadius(10)
                        .shadow(radius: 5)
                }
            }
            .padding(.horizontal, 30)
        }
    }
}

#Preview {
    ContentView()
}
