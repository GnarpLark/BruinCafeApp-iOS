//
//  HeaderBar.swift
//  BruinCafeApp-iOS
//
//  Created by Student on 11/28/26.
//

import SwiftUI

/*struct HeaderBar: View {
    @Environment(CafeStore.self) private var store
    @Binding private var isShowingLocationSheet: Bool
    
    init(isShowingLocationSheet: Binding<Bool>) {
        self._isShowingLocationSheet = isShowingLocationSheet
    }
    
    var body: some View {
        HStack {
            Button(action: { isShowingLocationSheet = true }) {
                Text("Location")
                    .font(.headline)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(.gray)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            
            Spacer()
            
            Text("Cart (\(store.cart.values.reduce(0, +))")
                .font(.headline)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(Color("BrandOrange"))
                .foregroundColor(.white)
                .cornerRadius(8)
        }
        .padding(.horizontal)
        .sheet(isPresented: $isShowingLocationSheet) {
            LocationView()
        }
    }
}

#Preview {
    HeaderBar(false)
}
*/
