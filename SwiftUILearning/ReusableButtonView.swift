//
//  ReusableButtonView.swift
//  SwiftUILearning
//
//  Created by Laxmikanth Reddy on 23/08/25.
//

import SwiftUI

struct ReusableButtonView: View {
    var body: some View {
        ZStack {
            Color.brown.ignoresSafeArea()
            VStack {
                // Fixed Header
                Text("Profile")
                    .font(.largeTitle)
                    .padding()
                    .background(Color.blue.opacity(0.2))
                
                Divider()
                    .frame(height: 2)
                    .background(.blue)
                    .padding(12)
                
                // Scrollable Section
                ScrollView {
                    VStack(spacing: 20) {
                        ForEach(1...50, id: \.self) { index in
                            Text("Detail Item \(index)")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.green.opacity(0.2))
                                .cornerRadius(10)
                        }
                    }
                    .padding(16)
                }
                
                // Fixed Footer
                Button("Save") {
                    print("Saved!")
                }
                .padding()
                .background(Color.orange.opacity(0.3))
                .cornerRadius(8)
            }
        }
        
    }
}

struct ReusableButtonView_Previews: PreviewProvider {
    static var previews: some View {
        ReusableButtonView()
    }
}
