//
//  BottomNavBar.swift
//  BruinCafeApp-iOS
//
//  Created by Student on 11/29/26.
//

import SwiftUI

struct BottomNavBar: View {
    @Binding var showingNewsAlert: Bool
    
    var body: some View {
        HStack(spacing: 8) {
            Button(action: {}) {
                //Text("Home")
                Image(systemName: "house.fill")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(Color(.white))
                    .lineLimit(1)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
            }
            .background(Color.gray)
            .cornerRadius(8)
            
            Button(action: {
                showingNewsAlert = true
            }) {
                //Text("News")
                Image(systemName: "newspaper.fill")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(Color(.white))
                    .lineLimit(1)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                
            }
            .background(Color.gray)
            .cornerRadius(8)
            
            /*NavigationLink(destination: OrderHistoryView()) {
                Text("Order History")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(Color(.white))
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
            }
            .background(Color.gray)*/
        }
        .padding(.horizontal, 10)
        .padding(.bottom, 5)    }
}

/*#Preview {
    BottomNavBar(true)
}*/
