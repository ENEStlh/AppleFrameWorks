//
//  DetailView.swift
//  Apple Frameworks
//
//  Created by ENES TALHA KIR on 21.02.2026.
//

import SwiftUI

struct DetailView: View {
    
    var framework: Framework
    @State var isSafariViewPresented: Bool = false
    var body: some View {
        
        VStack{
            
            
            FrameworkTitleView(framework: framework)
            Text(framework.description).font(.body).padding()
            Spacer()
            Button {
                isSafariViewPresented = true
            }label: {
//                AFButton(title: "Learn More", buttonColor: .red, textColor: .white)
                
                Label("Learn More", systemImage: "book.fill").frame(width: 240, height: 30)
            }.buttonStyle(.glass).tint(.red).padding(.bottom,60)
            
        }.fullScreenCover(isPresented: $isSafariViewPresented){
            SafariView(url: URL(string: framework.urlString) ?? URL(string: "www.apple.com")!)
        }
        
    }

}
              
            

#Preview {
    DetailView(framework: MockData.sampleFramework)
}
