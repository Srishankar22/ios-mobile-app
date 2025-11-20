//
//  BookDetailsView.swift
//  LearnOne
//
//  Created by Srishankar Sumatharan on 2025-11-20.
//

import SwiftUI

struct BookDetailsView: View {
    
    var book: Book
    
    var body: some View {
        VStack(){
            Text("Book Details")
                .font(.largeTitle)
                .bold()
                .padding()
            
            Text(book.title)
                .font(.title)
                .fontWeight(.semibold)
            Text(book.author)
                .font(.headline)
            Text(book.summary)
        }
    }
}

#Preview {
    BookDetailsView(book: Book(title: "AA", author: "bb", summary: "cc"))
}
