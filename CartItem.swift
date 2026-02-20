//
//  CartItem.swift
//  POSApps
//
//  Created by student on 20/02/26.
//

import Foundation

class CartItem {
    let item: Item
    var quantity: Int
    init(item: Item, quantity: Int) {
        self.item = item
        self.quantity = quantity
    }
    func subtotal() -> Int {
        return item.price * quantity
    }
}
