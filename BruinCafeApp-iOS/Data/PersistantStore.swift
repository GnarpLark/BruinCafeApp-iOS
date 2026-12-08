//
//  PersistantStore.swift
//  BruinCafeApp-iOS
//
//  Created by Eli Feaster on 11/19/26.
//

import Foundation

/*final class PersistantStore {
    private let ordersKey = "local_completed_orders"
    private let punchesKey = "user_rewards_punches"
    
    init() {}
    
    // Persists the array of completed orders into UserDefaults as encoded JSON data
    func saveOrders(_ orders: [PastOrder]) {
        if let data = try? JSONEncoder().encode(orders) {
            UserDefaults.standard.set(data, forKey: ordersKey)
        }
    }
    
    // Loades the stored completed orders from UserDefaults, returning an empty array if none exists
    func loadOrders() -> [PastOrder] {
        guard let data = UserDefaults.standard.data(forKey: ordersKey),
              let orders = try? JSONDecoder().decode([PastOrder].self, from: data) else {
            return []
        }
        
        return orders
    }
    
    // Persists current reward punches (1...10)
    func savePunches(_ punches: Int) {
        UserDefaults.standard.set(punches, forKey: punchesKey)
    }
    
    // Loads the stored reward punch count from UserDefaults, defaulting to 1
    func loadPunches() -> Int {
        let val = UserDefaults.standard.integer(forKey: punchesKey)
        return val > 0 ? val : 1
    }
}*/
