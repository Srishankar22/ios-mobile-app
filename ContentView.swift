//
//  ContentView.swift
//  LearnOne
//
//  Created by Srishankar Sumatharan on 2025-11-20.
//

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject var bookViewModel: BookViewModel
    @AppStorage("isDarkMode") var isDarkMode: Bool = false
    @State private var showSheet = false
    
    @State var bookName: String = ""
    @State var authoerName: String = ""
    @State var summaryBook: String = ""
    
    
    var body: some View {
        
        NavigationStack() {
            
            VStack(alignment: .leading, spacing:5){
                HStack{
                    EditButton()
                        .font(.title2)
                    
                    Spacer()
                    
                    Button("+"){
                        showSheet = !showSheet
                    }
                    .font(.title)
                    .sheet(isPresented: $showSheet) {
                        VStack{
                            
                            Button("Cancel"){
                                showSheet = !showSheet
                            }
                            .buttonStyle(.borderedProminent)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                            .padding()
                            
                            Text("Add Book")
                                .font(.title)
                                .fontWeight(.bold)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                            Form{
                                Section{
                                    TextField("Title", text: $bookName)
                                    TextField("Authoer", text: $authoerName)
                                    TextField("Summary", text: $summaryBook)
                                    
                                    Button("Add Book"){
                                        bookViewModel.addBook(title: bookName, author: authoerName, summary: summaryBook)
                                        
                                        showSheet = !showSheet
                                    }
                                    .buttonStyle(.borderedProminent)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    
                                }
                            }
                        }
                        .background(Color(.systemGroupedBackground))
                    }

                  
                }
                .padding(.horizontal)
                
                Text("Book List")
                    .font(.largeTitle)
                    .padding()
                    .fontWeight(.bold)
                                
                List{
                    ForEach(bookViewModel.books){book in
                        
                        NavigationLink(destination:BookDetailsView(book: book)){
                            VStack(alignment:.leading){
                                Text(book.title)
                                    .font(.title3)
                                    .fontWeight(.semibold)
                                
                                Text(book.author)
                                    .foregroundColor(Color.gray)
                            }
                        }
                    }
                    .onDelete(perform: bookViewModel.deleteBook)
                }
                
                Toggle("Dark Mode",isOn: $isDarkMode)
                    .padding()
                    .font(.title2)
                    .fontWeight(.bold)
                
            }
            .background(Color(.systemGroupedBackground))  // ← grey background
            .preferredColorScheme(isDarkMode ? .dark : .light)
        }
    }
    
}

#Preview {
    ContentView()
        .environmentObject(BookViewModel())
}



