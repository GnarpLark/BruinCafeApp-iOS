//
//  CartView.swift
//  BruinCafeApp-iOS
//
//  Created by Student on 11/28/26.
//

import SwiftUI

struct CartView: View {
    @Environment(CafeStore.self) private var store: CafeStore
    @State private var showingLocationSheet: Bool = false
    //@State private var storage: PersistantStore = PersistantStore()
    
    var body: some View {
        VStack(spacing: 15) {
            MinimalHeaderBar(cartButtonDisabled: true)
            /*
            // Header Bar & Location Button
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
                
                Text("Cart (\(store.cart.values.reduce(0, +)))")
                    .font(.headline)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color("BrandOrange"))
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
            .padding(.horizontal)
            .sheet(isPresented: $showingLocationSheet) {
                LocationView()
            }*/
            
            Text("Your Cart")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(Color("BrandBlue"))
                .padding(.top, 5)
            
            if let unwrappedLocationName = store.selectedLocation.displayName as? String {
                Text("Order Summary - \(unwrappedLocationName)")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundColor(.secondary)
            } else {
                Text("Order Summary - NO LOCATION SELECTED")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundColor(.secondary)
            }
            
            Text("⚠️ Note: Changing your location will empty your cart.")
                .font(.caption)
                .bold()
                .foregroundColor(Color("BrandRed"))
                .padding(.horizontal)
            
            if store.cart.isEmpty {
                Spacer()
                
                Text("Your cart is currently empty.")
                    .foregroundColor(.secondary)
                
                Spacer()
            } else {
                ScrollView {
                    VStack(spacing: 10) {
                        ForEach(Array(store.cart.keys), id: \.id) { item in
                            CartItemCard(
                                item: item,
                                quantity: store.cart[item] ?? 0,
                                onAdd: { store.addToCart(cartItem: item) },
                                onRemove: { store.removeFromCount(cartItem: item) }
                            )
                        }
                        /*ForEach(Array(store.cart.keys), id: \.id) { item in
                            let currentQty: Int = store.cart[item] ?? 0
                            var invIndex: Int = -1
                            var availableStock: Int = 0 // Default value
                            
                            ForEach(store.inventory.indices, id: \.self) { index in
                                if item.itemId == store.inventory[index].itemId {
                                    invIndex = index
                                    availableStock = store.inventory[invIndex].quantityOnHand
                                }
                            }
                            
                            CartItemCard(
                                name: item.name,
                                description: item.description,
                                price: item.price,
                                quantity: currentQty,
                                onAdd: {
                                    if availableStock > 0 {
                                        var invQuantity: Int = store.inventory[invIndex].quantityOnHand
                                        invQuantity -= 1
                                        
                                        store.inventory[invIndex].quantityOnHand = invQuantity
                                        //store.inventory[invIndex].quantityOnHand -= 1
                                        store.cart[item, default: 0] += 1
                                    }
                                },
                                onRemove: {
                                    var invQuantity: Int = store.inventory[invIndex].quantityOnHand
                                    invQuantity += 1
                                    
                                    store.inventory[invIndex].quantityOnHand = invQuantity
                                    if currentQty > 1 {
                                        store.cart[item]? -= 1
                                    } else {
                                        store.cart.removeValue(forKey: item)
                                    }
                                }
                            )
                        }*/
                    }
                    .padding(.horizontal)
                }
            }
        }
    }
}

/*#Preview {
    CartView()
}
*/
