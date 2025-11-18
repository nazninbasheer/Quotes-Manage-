// view Model 
import UIKit

class QuoteViewModel: ObservableObject {
    @Published var quotes :[QuoteModel] = []
   //add quotes 
    func addQuote(quote :String){
        let newQuote = QuoteModel(quote:quote)
        quotes.append(newQuote)
      
    }

    // delete quotes 
    func deleteQuote(at offset :IndexSet){
        quotes.remove(atOffsets: offset)
    }

    // add to favourite 
    func isToggle(quote :QuoteModel)  {
        if let index = quotes.firstIndex(where: {$0.id == quote.id })
        {
            quotes[index].isFavourite.toggle()
        }
    }
}
