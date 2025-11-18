
import UIKit

class QuoteViewModel: ObservableObject {
    @Published var quotes :[QuoteModel] = []
   
    func addQuote(quote :String){
        let newQuote = QuoteModel(quote:quote)
        quotes.append(newQuote)
      
    }
    func deleteQuote(at offset :IndexSet){
        quotes.remove(atOffsets: offset)
    }
    
    func isToggle(quote :QuoteModel)  {
        if let index = quotes.firstIndex(where: {$0.id == quote.id })
        {
            quotes[index].isFavourite.toggle()
        }
    }
}
