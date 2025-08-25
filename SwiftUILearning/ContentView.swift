//
//  ContentView.swift
//  SwiftUILearning
//
//  Created by Laxmikanth Reddy on 21/08/25.
//

import SwiftUI

struct ContentView: View {
    @State private var userName = ""
    @State private var password = ""
    
    var body: some View {
        NavigationStack {
        ZStack {
            Color.gray.ignoresSafeArea()
            
            // Background Image
            Image("bg_image") // 👈 use your image asset name
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
                .blur(radius: 6) // 🔹 blur
            VStack(alignment: .center) {
                
                Text("Login")
                    .font(.largeTitle)
                    .foregroundColor(.white) // for contrast on bg
                
                TextField("Username", text: $userName)
                    .padding()
                    .background(Color.white.opacity(0.8))
                    .cornerRadius(8.0)
                
                SecureField("Password", text: $password)
                    .padding()
                    .background(Color.white.opacity(0.8))
                    .cornerRadius(8.0)
                
                HStack(spacing: 4) {
                    Button {
                        debugPrint("Login tapped")
                        NavigationLink {
                            ReusableButtonView()
                        } label: {
                            Text("Login")
                        }

                    } label: {
                        Text("Login")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .clipShape(Capsule())
                    }
                    
                    Button {
                        debugPrint("Forgot password tapped")
                    } label: {
                        Text("Forgot password")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .padding()
                            .background(Color.green)
                            .foregroundColor(.white)
                            .clipShape(Capsule())
                    }
                }
                .frame(height: 45)
                .padding()
                
                Text(userName)
                    .font(.subheadline)
                    .foregroundColor(.white)
                //                ReusableButtonView()
                
            }
            .padding()
        }
    }
    }

}


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
