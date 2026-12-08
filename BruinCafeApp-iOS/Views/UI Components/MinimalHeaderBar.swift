//
//  CartHeaderBar.swift
//  BruinCafeApp-iOS
//
//  Created by Student on 11/29/26.
//

import SwiftUI

struct MinimalHeaderBar: View {
    @Environment(CafeStore.self) private var store
    @State private var showingLocationSheet: Bool = false
    
    @State public var cartButtonDisabled: Bool
    
    init(cartButtonDisabled: Bool?) {
        self.cartButtonDisabled = cartButtonDisabled ?? false
    }
    
    var body: some View {
        HStack {
            Button(action: { showingLocationSheet = true }) {
                Text("Location")
                    .font(.headline)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(.gray)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            
            Spacer()
            
            if !cartButtonDisabled {
                NavigationLink(destination: CartView()) {
                    Text("Cart (\(store.cart.values.reduce(0, +)))")
                        .font(.headline)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color("BrandRed"))
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }
            } else {
                Text("Cart (\(store.cart.values.reduce(0, +)))")
                    .font(.headline)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color("BrandOrange"))
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
        }
        .padding(.horizontal)
        .sheet(isPresented: $showingLocationSheet) {
            LocationView()
        }
    }
}

/*#Preview {
    CartHeaderBar()
}
*/
