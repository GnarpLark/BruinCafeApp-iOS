//
//  HeaderBar.swift
//  BruinCafeApp-iOS
//
//  Created by Student on 11/28/26.
//

import SwiftUI

struct HeaderBar: View {
    @Environment(CafeStore.self) private var store
    @State private var showingLocationSheet: Bool = false
    
    @State public var showLogo: Bool
    @State public var showStaffLogin: Bool
    @State public var cartButtonDisabled: Bool
    
    init(showLogo: Bool?, showStaffLogin: Bool?, cartButtonDisabled: Bool?) {
        self.showLogo = showLogo ?? true
        self.showStaffLogin = showStaffLogin ?? false
        self.cartButtonDisabled = cartButtonDisabled ?? true
    }
    
    var body: some View {
        HStack {
            if showLogo {
                Image("BruinCafeLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 38)
                    .padding(.horizontal, 4)
                    .padding(.vertical, 4)
                
                Spacer()
            }
            
            Button(action: { showingLocationSheet = true }) {
                Text("Location")
                    .font(.headline)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 11)
                    .background(.gray)
                    .foregroundColor(.white)
                    .cornerRadius(6)
            }
            
            
            Spacer()
            
            if showStaffLogin == true {
                //NavigationLink(destination: StaffLoginView()) {
                    Text("Staff Login")
                        .font(.caption)
                        .bold()
                        .padding(.horizontal, 10)
                        .padding(.vertical, 11)
                        .background(Color("BrandBlue"))
                        .foregroundColor(.white)
                        .cornerRadius(6)
                //}
            }
            /*// Staff Login Portal Button -> Navigates to StaffLoginView
             NavigationLink(destination: StaffLoginView(globalStock: $globalStock, selectedLocation: $selectedLocation)) {
             Text("Staff Login")
             .font(.caption)
             .bold()
             .padding(.horizontal, 10)
             .padding(.vertical, 11)
             .background(Color("BrandBlue"))
             .foregroundColor(.white)
             .cornerRadius(6)
             }
             }*/
            
            if !cartButtonDisabled {
                NavigationLink(destination: CartView()) {
                    Text("Cart (\(store.cart.values.reduce(0, +)))")
                        .font(.headline)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(Color("BrandRed"))
                        .foregroundColor(.white)
                        .cornerRadius(6)
                }
            } else {
                Text("Cart (\(store.cart.values.reduce(0, +)))")
                    .font(.headline)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(Color("BrandOrange"))
                    .foregroundColor(.white)
                    .cornerRadius(6)
            }
        }
        .padding(.horizontal)
        .sheet(isPresented: $showingLocationSheet) {
            LocationView()
        }
    }
}

/*#Preview {
    HeaderBar(showStaffLogin: false, )
}*/

