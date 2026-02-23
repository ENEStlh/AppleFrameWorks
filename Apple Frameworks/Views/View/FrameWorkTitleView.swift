//
//  FrameWorkTitleView.swift
//  Apple Frameworks
//
//  Created by ENES TALHA KIR on 21.02.2026.
//

import SwiftUI

struct FrameworkTitleView : View {
    let framework : Framework
    
    var body: some View {
        VStack{
            Image(framework.imageName).resizable().frame(width: 90 , height: 90)
            
            Text(framework.name).font(.title2)
                .fontWeight(.semibold)
                .foregroundStyle(Color(.label))
                .scaledToFit()
                .minimumScaleFactor(0.6)
        }.padding()
    }
}
#Preview {
    FrameworkTitleView(framework: MockData.sampleFramework)
}
