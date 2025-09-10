//
//  Code.swift
//  BasicsOfCombine
//
//  Created by Lindokuhle Khumalo on 2025/09/06.
//

import Foundation
import Combine

var cancellable = Set<AnyCancellable>()

func run() {
    Just(42)
        .delay(for: 4, scheduler: DispatchQueue.main)
        .sink { value in
            print(value)
        }
        .store(in: &cancellable)
    
    [1, 2, 3, 4, 5, 6, 7]
        .publisher
        .filter { $0.isMultiple(of: 2) == false }
        .map { $0 * $0 }
        .delay(for: 5, scheduler: DispatchQueue.main)
        .sink { value in
            print(value)
        }
        .store(in: &cancellable)
}
