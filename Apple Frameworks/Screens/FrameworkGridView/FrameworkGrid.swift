//
//  FrameworkGrid.swift
//  Apple Frameworks
//
//  Created by ENES TALHA KIR on 21.02.2026.
//

import SwiftUI

struct FrameworkGrid: View {
    
    @StateObject var viewModel = AppleFrameWorkViewModel()
    
    
    var body: some View {
        
        
        NavigationStack{
            ScrollView{
                LazyVGrid(columns:viewModel.columns){
                    
                    ForEach(MockData.frameworks){framework in
                        NavigationLink(value: framework) { FrameworkTitleView(framework: framework)
                            
                            
                        }
                    }
                }
                
            }.navigationTitle("📱 Frameworks")
                .navigationDestination(for: Framework.self){
                    framework in DetailView(framework: framework)
                }
            
            
            
        }
        
    }
}
    
    
    #Preview {
        FrameworkGrid()
    }
    
    
    

