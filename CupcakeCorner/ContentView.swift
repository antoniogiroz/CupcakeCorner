//
//  ContentView.swift
//  CupcakeCorner
//
//  Created by Antonio Giroz on 19/10/25.
//

import SwiftUI

struct ContentView: View {
    @State private var order = Order()
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Select your cake type", selection: $order.type) {
                        ForEach(Order.types.indices, id: \.self) {
                            Text(Order.types[$0])
                        }
                    }
                    
                    Stepper("Number of cakes: \(order.quantity)", value: $order.quantity, in: 3...20)
                }
                
                Section {
                    Toggle("Any special request?", isOn: $order.isSpecialRequest)
                    
                    if order.isSpecialRequest {
                        Toggle("Add extra frosting", isOn: $order.addExtraFrosting)
                        Toggle("Any extra sprinkles", isOn: $order.addExtraSprinkles)
                    }
                }
                
                Section {
                    NavigationLink("Delivery details") {
                        AddressView(order: order)
                    }
                }
            }
            .navigationTitle("Cupckake Corner")
        }
    }
}

#Preview {
    ContentView()
}
