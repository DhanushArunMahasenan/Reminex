//
//  WhatIsReminex.swift
//  Reminex
//
//  Created by Dhanush Arun.
//

import SwiftUI

struct WhatIsReminex: View {
    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()
            
            VStack(alignment: .leading) {
                HStack {
                    Spacer()
                    
                    Text("What is Reminex?")
                        .font(.title)
                        .foregroundColor(.blue)
                        .bold()
                        .padding(.top, -10)
                    
                    Spacer()
                }
                
                HStack {
                    Spacer()
                    
                    Text("""
                        Reminex is a digital tool for improving the lives of Alzheimer's patients and their caregivers using Machine Learning.
                    """)
                    .font(.system(size: 19))
                    .foregroundColor(.white)
                    .bold()
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.top, 5)
                    
                    Spacer()
                }
                
                HStack {
                    Spacer()
                    
                    Image("AppLogo")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 200, height: 180)
                    
                    Spacer()
                }
                
                HStack {
                    Spacer()
                    
                    Text("Features of Reminex:")
                        .font(.title)
                        .foregroundColor(.blue)
                        .bold()
                    
                    Spacer()
                    
                }
                
                VStack(alignment: .leading, spacing: 10) {
                    BulletList(text: "Enhances patients' memory for daily tasks")
                    
                    BulletList(text: "Stimulates memory through the use of unseen pictures in an album")
                    
                    BulletList(text: "Patient engagement through quizzes")
                    
                }
                .padding(.top, 2)
                
                Spacer()
                
                HStack {
                    Spacer()
                    
                    NavigationLink(destination: WhatIsAlzheimer().navigationBarBackButtonHidden(true)) {
                        Text("← Back")
                            .font(.headline)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    
                    Spacer()
                    
                    //To bring to main page
                    NavigationLink(destination: MainPage().navigationBarBackButtonHidden(true)) {
                        Text("Next →")
                            .font(.headline)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    
                    Spacer()
                    
                }
                
            }
        }
        
    }
    
}


//To help create bullet point lists
struct BulletList2: View {
    var text: String

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Text("•")
                .foregroundColor(.white)
                .font(.system(size: 30))
            Text(text)
                .bold()
                .font(.system(size: 19))
                .foregroundColor(.white)
                .padding(.top, -1)
                .fixedSize(horizontal: false, vertical: true) // Allow text to wrap
        }
    }
}

struct WhatIsReminex_Previews: PreviewProvider {
    static var previews: some View {
        WhatIsReminex()
    }
}
