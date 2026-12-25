//
//  LoadState.swift
//  AppleBank
//
//  Created by Vijaya Durga on 25/12/26.
//

import Foundation

enum LoadState<Value: Equatable>: Equatable {
    case idle
    case loading
    case loaded(Value)
    case failed(String)
}
