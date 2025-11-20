//
//  BookViewModel.swift
//  LearnOne
//
//  Created by Srishankar Sumatharan on 2025-11-20.
//


import Foundation
import Combine
import SwiftUI

class BookViewModel: ObservableObject {
    
    @Published var books: [Book] = [
        Book(title: "SampleBook1", author: "Vaidesh", summary: "This is test book1"),
        Book(title: "SampleBook2", author: "Shankar", summary: "This is test book2"),
        Book(title: "SampleBook3", author: "Ajai", summary: "This is test book3"),
        Book(title: "SampleBook4", author: "Aakif", summary: "This is test book4")
    ]
    
    func addBook(title: String, author: String, summary: String) {
        let newBook = Book(title: title, author: author, summary: summary)
        books.append(newBook)
    }
    
    func deleteBook(at offsets: IndexSet) {
        books.remove(atOffsets: offsets)
    }
    
    
}
