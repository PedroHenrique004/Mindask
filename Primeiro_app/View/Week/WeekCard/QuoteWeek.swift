import SwiftUI

struct QuoteWeek: View {
    
    var quote: String?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            
            Text("Frase do dia:")
                .fontWeight(.bold)
                .foregroundStyle(.white)
                .lineLimit(1)
                .minimumScaleFactor(0.01)
                .allowsTightening(true)
                .layoutPriority(1)

            Text(quote ?? NSLocalizedString("no_quote_registered", comment: ""))
                .italic()
                .foregroundStyle(.white)
                .font(.caption)
        }
    }
}

#Preview {
    QuoteWeek(quote: nil)
}
