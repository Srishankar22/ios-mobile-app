//
//  Book.swift
//  LearnOne
//
//  Created by Srishankar Sumatharan on 2025-11-20.
//

import Foundation

struct Book: Identifiable{
    let id = UUID()
    var title: String
    var author: String
    var summary: String
}
