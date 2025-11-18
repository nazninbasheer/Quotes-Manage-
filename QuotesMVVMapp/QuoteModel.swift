// model 
import Foundation

struct QuoteModel :Identifiable {
    let id = UUID()
    var quote :String
    var isFavourite : Bool = false
}
