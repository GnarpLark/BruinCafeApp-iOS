//
//  LunchView.swift
//  BruinCafeApp-iOS
//
//  Created by Student on 11/29/26.
//

import SwiftUI

struct MealView: View {
    @Environment(CafeStore.self) private var store
    @Environment(\.dismiss) var dismiss
    
    //@State private var dailyMenu: DayMenu
    @State private var showingAddedAlert: Bool = false
    @State private var showingNewsAlert: Bool = false
    
    init(/*dailyMenu: DayMenu*/) {
        //self.dailyMenu = dailyMenu
    }
    
    var body: some View {
        VStack(spacing: 12) {
            MinimalHeaderBar(cartButtonDisabled: false)
            
            ScrollView {
                VStack(spacing: 20) {
                    VStack(spacing: 4) {
                        Text("\(store.selectedLocation.displayName) - Today's Lunch")
                            .font(.title2)
                            .bold()
                            .foregroundColor(Color("BrandBlue"))
                            .multilineTextAlignment(.center)
                        
                        Text("Serving hours: 11:00 AM - 1:30PM")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding(.top)
                    
                    // Daily Special Card
                    /*VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text(dailyMenu.dayOfWeek.uppercased())
                                .font(.caption)
                                .bold()
                                .padding(.horizontal, 8)
                                .padding(.vertical, 4)
                                .background(Color("BrandOrange"))
                                .foregroundColor(.white)
                                .cornerRadius(4)
                            
                            Spacer()
                            
                            Text("Price Not Available")
                                .font(.title3)
                                .bold()
                                .foregroundColor(Color("BrandGreen"))
                        }
                        
                        Text(dailyMenu.items.first?.name ?? "No Meals Available Today")
                            .font(.title2)
                            .bold()
                            .foregroundColor(.primary)
                        
                        Text(dailyMenu.items.first?.description ?? "")
                            .font(.body)
                            .foregroundColor(.secondary)
                        
                        HStack {
                            Text("Amount In Stock: ??")
                                .font(.subheadline)
                                .bold()
                                .foregroundColor(Color("BrandGreen"))
                            
                            Spacer()
                            
                            Button(action: {
                                showingAddedAlert = true
                            }) {
                                Text("Add to Cart")
                                    .font(.headline)
                                    .padding(.horizontal, 20)
                                    .padding(.vertical, 10)
                                    .background(.gray)
                                    .foregroundColor(.white)
                                    .cornerRadius(8)
                            }
                        }
                    }
                    .padding()
                    .background(Color("CardBackground"))
                    .cornerRadius(12)
                    .padding(.horizontal)*/
                    
                    // Weekly Schedule View EVENTUALLY
                }
            }
            Spacer()
            
            BottomNavBar(showingNewsAlert: $showingNewsAlert)
        }
        .background(Color("AppBackground").ignoresSafeArea())
        .navigationTitle("Lunch Menu")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Added to Cart", isPresented: $showingAddedAlert) {
            Button("OK", role: .cancel) { dismiss() }
        } message: {
            Text("The lunch menus are currently bugged! More work is needed!")
        }
    }
}

/*#Preview {
    LunchView()
}*/
