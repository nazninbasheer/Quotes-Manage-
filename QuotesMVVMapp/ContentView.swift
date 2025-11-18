
import SwiftUI

struct ContentView: View {
    @StateObject var viewModel = QuoteViewModel()
    @State private var newQuote = ""
    @State private var search = ""
    var body: some View {
       
            TabView {
                ZStack{
                    Color.yellow.opacity(0.2)
                        .ignoresSafeArea()
                VStack{
                    Text("QUOTES")
                        .font(.headline)
                        .fontWeight(.bold)
                        .padding()
                    // serach quotes
              
                    TextField("Search Quotes",  text: $search)
                        .textFieldStyle(.roundedBorder)
                        .padding()
                    
                    
                    HStack{
                    TextField("Quotes",  text: $newQuote)
                        .textFieldStyle(.roundedBorder)
                        .padding()
                       
                   // add button 
                    Button(action:  {
                        viewModel.addQuote(quote: newQuote)
                        newQuote = ""
                    }) {
                       Image(systemName: "plus")
                    }.padding()
                        .foregroundColor(Color.white)
                        .background(Color.black)
                        .cornerRadius(20)
                        .padding()
                       
                        
                    }.padding()
                    
                   //quotes list
                            
                    List{
                        ForEach($viewModel.quotes.filter{
                            taskBinding in
                            search.isEmpty || taskBinding.quote.wrappedValue.localizedStandardContains(search)
                        }){
                        $q in
                            HStack{
                                Text(q.quote).font(.callout)
                                Spacer()
                                
                                Button(action: { viewModel.isToggle(quote: q)})
                                {
                                    Image(systemName: q.isFavourite ?  "heart.fill" : "heart")
                                        .foregroundColor(Color.red)
                                
                                }
                            }
                        }.onDelete(perform: viewModel.deleteQuote)
                    }
                    
                }
                }
                    .tabItem {
                        Image(systemName: "house").foregroundColor(Color.black)
                        Text("Home")
                    }
                VStack{
                    Text("Favourites").font(.title).fontWeight(.heavy)
                    
                    List{
                        ForEach(viewModel.quotes.filter({$0.isFavourite})){
                            fav in
                            HStack{
                                Text(fav.quote).font(.callout)
                                Spacer()
                                
                                Button(action: { viewModel.isToggle(quote: fav)})
                                {
                                    Image(systemName: fav.isFavourite ?  "heart.fill" : "heart")
                                        .foregroundColor(Color.red)
                                
                                }
                            }
                        }.onDelete(perform: viewModel.deleteQuote)
                            
                        }
                    }
                }
                    .tabItem {
                        Image(systemName: "heart").foregroundColor(Color.red)
                        Text("Favorite")
                    }
           
        }
    }


struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
