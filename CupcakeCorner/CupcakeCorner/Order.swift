//
//  Order.swift
//  CupcakeCorner
//
//  Created by BÙI TIẾN DŨNG on 27/3/25.
//

import Foundation

@Observable
class Order : Codable {
    
    enum Codingkeys : String, CodingKey {
        case _type = "type"
        case _quantity = "quantity"
        case _specialRequestEnabled = "specialRequestEnabled"
        case _extraFrosting = "extraFrosting"
        case _addSprinkles = "addSprinkles"
        case _name = "name"
        case _streetAddress = "streetAddress"
        case _city = "city"
        case _zip = "zip"
    }
    
    static let types = ["Vanilla", "Strawberry", "Chocolate", "Rainbow"]

    var type = 0
    var quantity = 3

    var specialRequestEnabled = false {
        didSet {
            extraFrosting = false
            addSprinkles = false
        }
    }
    
    var extraFrosting = false
    var addSprinkles = false
    
    var name: String {
        didSet {
            UserDefaults.standard.set(name.trimmingCharacters(in: .whitespacesAndNewlines), forKey: "name")
        }
    }
    
    var streetAddress: String {
        didSet {
            UserDefaults.standard.set(streetAddress.trimmingCharacters(in: .whitespacesAndNewlines), forKey: "streetAddress")
        }
    }
    
    var city: String {
        didSet {
            UserDefaults.standard.set(city.trimmingCharacters(in: .whitespacesAndNewlines), forKey: "city")
        }
    }
    
    var zip: String {
        didSet {
            UserDefaults.standard.set(zip.trimmingCharacters(in: .whitespacesAndNewlines), forKey: "zip")
        }
    }
    
    var hasValidAddress: Bool {
        checkAddressPartion(name) && checkAddressPartion(streetAddress) && checkAddressPartion(city) && checkAddressPartion(zip)
    }
    
    var cost: Decimal {
        // $2 per cake
        var cost = Decimal(quantity) * 2

        // complicated cakes cost more
        cost += Decimal(type) / 2

        // has special requests
        if !specialRequestEnabled {
            // $1/cake for extra frosting
            if extraFrosting {
                cost += Decimal(quantity)
            }
            
            // $0.50/cake for sprinkles
            if addSprinkles {
                cost += Decimal(quantity) / 2
            }
            
        }

        return cost
    }
    
    func checkAddressPartion(_ addressPartion: String) -> Bool {
        if addressPartion.isEmpty {
            return false
        }
        
        if addressPartion.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return false
        }
        
        return true
    }
    
    init() {
        name = UserDefaults.standard.string(forKey: "name") ?? ""
        streetAddress = UserDefaults.standard.string(forKey: "streetAddress") ?? ""
        city = UserDefaults.standard.string(forKey: "city") ?? ""
        zip = UserDefaults.standard.string(forKey: "zip") ?? ""
    }
}
