//
//  WhatIsAlzheimerView.swift
//  Reminex
//
//  Created by Dhanush Arun.
//

import SwiftUI

struct WhatIsAlzheimer: View {
    @State var textSize: CGFloat = 19

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack {
                Text("Alzheimer's Disease")
                    .font(.title)
                    .foregroundColor(.blue)
                    .bold()
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
                    .padding(.bottom, 20)
                    .padding(.top, -40)

                Spacer()

                Text("""
                A brain disease that causes a slow decline in memory, thinking, and reasoning skills. \
                This disease has no cure and limited therapeutic options, making it a global health crisis.
                """)
                .font(.system(size: textSize))
                .foregroundColor(.white)
                .bold()
                .multilineTextAlignment(.center)
                .padding(.horizontal)
                .fixedSize(horizontal: false, vertical: true)


                Image("AlzheimerBrain")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(maxWidth: 340, maxHeight: 300)

                Spacer()

                Text("Key Facts:")
                    .font(.title)
                    .foregroundColor(.blue)
                    .bold()
                    .frame(maxWidth: .infinity, alignment: .center)

                VStack(alignment: .leading, spacing: 20) {
                    BulletList(text: "About 1 in 9 people above age 65 has Alzheimer’s.")
                    BulletList(text: "People aged 65+ projected to grow from 58M in 2021 to 88M by 2050.")
                }
                .padding(.horizontal)

                Spacer()

                NavigationLink(destination: WhatIsReminex().navigationBarBackButtonHidden(true)) {
                    Text("Next →")
                        .font(.headline)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                        .padding(.top, 60)
                }

                Spacer()
            }
            .padding()
        }
    }
}



//To help create bullet point lists
struct BulletList: View {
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
                .padding(.top, 2)
                .fixedSize(horizontal: false, vertical: true) // Allow text to wrap
        }
    }
}

struct WhatIsAlzheimer_Previews: PreviewProvider {
    static var previews: some View {
        WhatIsAlzheimer()
    }
}
