//
//  Code.swift
//  BasicsOfCombine
//
//  Created by Lindokuhle Khumalo on 2025/09/06.
//

import Foundation
import Combine

var cancellable = Set<AnyCancellable>() // This is where we store our value in case there is a delay

func run() {
    Just(42) // Creates and publishes the Int 42
        .delay(for: 4, scheduler: DispatchQueue.main)
        .sink { value in // Create a Subscriber to Listen to publisher
            print(value)
        }
        .store(in: &cancellable) // We store our value in &cancellable after it has been pubished
    
    [1, 2, 3, 4, 5, 6, 7]
        .publisher // used to -> values one by one
        .filter { $0.isMultiple(of: 2) == false }
        .map { $0 * $0 }
        .delay(for: 5, scheduler: DispatchQueue.main)
        .sink { value in
            print(value)
        }
        .store(in: &cancellable) // we can publish more than one value in a var
}
