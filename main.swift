//
//  main.swift
//  POSApps
//
//  Created by student on 20/02/26.
//

import Foundation
let app = main()
app.start()
class main {
    let cafes: [Cafe] = [
        Cafe(name: "Tuku-Tuku", menu: [
            Item(name: "Tahu isi", price: 10000),
            Item(name: "Nasi Kuning", price: 20000),
            Item(name: "Nasi Campur", price: 18000),
            Item(name: "Air mineral", price: 5000)
        ]),
        Cafe(name: "Gotri", menu: [
            Item(name: "Ayam Goreng", price: 30000),
            Item(name: "Es teh manis", price: 28000)
        ]),
        Cafe(name: "Madam Lie", menu: [
            Item(name: "Jus Alpukat", price: 15000),
            Item(name: "Ayam Bakar", price: 25000),
            Item(name: "Nasi Goreng", price: 22000)
        ]),
        Cafe(name: "Kopte", menu: [
            Item(name: "Teh Tarik", price: 14000),
            Item(name: "Rice bowl", price: 20000),
            Item(name: "Toast", price: 15000)
        ])
    ]
    var cart: [CartItem] = []
    
    func start() {
        mainMenu()
    }
    func mainMenu(){
        while true {
            print("\n=== WELCOME TO UC-WALK CAFETERIA ===")
            print("Please choose cafeteria:")
            for (index, cafe) in cafes.enumerated() {
                print("\(index + 1). \(cafe.name)")
            }
            print("-")
            print("[S]hopping Cart")
            print("[Q]uit")
            print("Your cafeteria choice : ", terminator: "")
            guard let input = readLine() else { continue }
            if let choice = Int(input), choice > 0, choice <= cafes.count {
                showCafeMenu(cafe: cafes[choice - 1])
            } else if input.lowercased() == "s" {
                showCart()
            } else if input.lowercased() == "q" {
                print("Thank you!")
                break
            } else {
                continue
            }
        }
    }
    func showCafeMenu(cafe: Cafe){
        while true {
            print("")
            print("Hi,Welcome to \(cafe.name) what would you like to order ?")
            print("")
            for (index, item) in cafe.menu.enumerated() {
                print("\(index + 1). \(item.name) - Rp \(item.price)")
            }
            print("[B]ack")
            print("Choice: ", terminator: "")
            guard let input = readLine()?.lowercased() else { continue }
            if input == "b" {
                return
            }
            guard let choice = Int(input),
                  choice > 0,
                  choice <= cafe.menu.count else {
                print("Invalid choice.")
                continue
            }
            let selectedItem = cafe.menu[choice - 1]
            print("Enter quantity: ", terminator: "")
            guard let qty = readPositiveInt() else {
                print("Invalid quantity.")
                continue
            }
            if let existing = cart.first(where: { $0.item.name == selectedItem.name }) {
                existing.quantity += qty
            } else {
                cart.append(CartItem(item: selectedItem, quantity: qty))
            }
            print("Item added to cart!")
        }
    }
    func readPositiveInt() -> Int? {
        if let input = readLine(),
           let number = Int(input),
           number > 0 {
            return number
        }
        return nil
    }
    func showCart() {
        while true {
            print("\n=== SHOPPING CART ===")
            if cart.isEmpty {
                print("Cart is empty.")
            } else {
                for (index, cartItem) in cart.enumerated() {
                    print("\(index + 1). \(cartItem.item.name) x\(cartItem.quantity) = Rp \(cartItem.subtotal())")
                }
                print("\nTotal: Rp \(calculateTotal())")
            }
            print("[B]ack")
            print("[P]ay")
            print("Choice: ", terminator: "")
            guard let input = readLine()?.lowercased() else { continue }
            if input == "b" {
                return
            } else if input == "p" {
                if cart.isEmpty {
                    print("Cannot checkout empty cart.")
                    continue
                }
                payment()
                return
            } else {
                continue
            }
        }
    }
    func payment() {
        let total = calculateTotal()
        print("\nTotal Payment: Rp \(total)")
        
        while true {
            print("Enter payment amount: ", terminator: "")
            guard let amount = readPositiveInt() else {
                print("Invalid input. Please enter a positive number.")
                continue
            }
            
            if amount < total {
                print("Payment must be equal to or greater than the total (Rp \(total)).")
                continue
            }
            
            let change = amount - total
            print("Payment successful!")
            print("Your change: Rp \(change)")
            cart.removeAll()
            return
        }
    }
    func calculateTotal() -> Int {
        return cart.reduce(0) { $0 + $1.subtotal() }
    }
}
