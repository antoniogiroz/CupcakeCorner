//
//  Order.swift
//  CupcakeCorner
//
//  Created by Antonio Giroz on 22/10/25.
//

import Foundation

@Observable
class Order: Codable {
    enum CodingKeys: String, CodingKey {
        case _type = "type"
        case _quantity = "quantity"
        case _isSpecialRequest = "isSpecialRequest"
        case _addExtraFrosting = "addExtraFrosting"
        case _addExtraSprinkles = "addExtraSprinkles"
        case _name = "name"
        case _city = "city"
        case _streetAddress = "streetAddress"
        case _postalCode = "postalCode"
    }
    
    static let types = ["Vanilla", "Strawberry", "Chocolate", "Rainbow"]
    
    var type = 0
    var quantity = 3
    var isSpecialRequest = false {
        didSet {
            if isSpecialRequest == false {
                addExtraFrosting = false
                addExtraSprinkles = false
            }
        }
    }
    var addExtraFrosting = false
    var addExtraSprinkles = false
    
    var name = ""
    var streetAddress = ""
    var city = ""
    var postalCode = ""
    
    var hasValidAddress: Bool {
        if name.isEmpty || streetAddress.isEmpty || city.isEmpty || postalCode.isEmpty {
            return false
        }
        
        return true
    }
    
    var cost: Decimal {
        // $2 per cake
        var cost = Decimal(quantity) * 2

        // complicated cakes cost more
        cost += Decimal(type) / 2

        // $1/cake for extra frosting
        if addExtraFrosting {
            cost += Decimal(quantity)
        }

        // $0.50/cake for sprinkles
        if addExtraSprinkles {
            cost += Decimal(quantity) / 2
        }

        return cost
    }
}
