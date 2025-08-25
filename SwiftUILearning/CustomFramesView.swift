//
//  CustomFramesView.swift
//  SwiftUILearning
//
//  Created by Laxmikanth Reddy on 24/08/25.
//

import SwiftUI

struct CustomFramesView: View {
    var body: some View {
            VStack{
                ZStack {
                    //            .background(.blue)
                    Circle()
                        .frame(width: 150,height: 150)
                        .foregroundColor(.gray)
                    VStack{
                        Text("Hello World")
                        //                    Spacer()
                        Text("Hello World")
                    }
                    .frame(width: 150,height: 150)
                }
                ZStack {
                    Rectangle()
                        .frame(width: 150,height: 150)
                        .foregroundColor(.gray)
                    VStack{
                        
                        Text("Hello World")
                        //                    Spacer()
                        Text("Hello World")
                    }
                    .frame(width: 150,height: 150)
                    
                    //            .background(.blue)
                }
            }
    }
}

struct CustomFramesView_Previews: PreviewProvider {
    static var previews: some View {
        CustomFramesView()
    }
}
