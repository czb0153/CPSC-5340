import SwiftUI

struct ContentView: View {

    @State private var counters: [EmojiCounter] = [
        EmojiCounter(emoji: "😊", count: 0),
        EmojiCounter(emoji: "😂", count: 0),
        EmojiCounter(emoji: "😍", count: 0),
        EmojiCounter(emoji: "🤩", count: 0),
        EmojiCounter(emoji: "😎", count: 0)
    ]

    var body: some View {
        NavigationView {
            List {
                ForEach($counters) { $counter in 
                    HStack {
                        Text(counter.emoji)
                        .font(.largeTitle)

                        Text("Counter: \(counter.count)")
                            .font(.headline)
                            .foregroundColor(.red)
                        
                        Spacer()

                        Button(action: {
                            counter.count += 1
                        }) {
                            Image(systemName: "plus.circle")
                                .font(.title2)
                                .foregroundColor(.green)
                        }
                        .buttonStyle(BorderlessButtonStyle())

                        Button(action: {
                            counter.count -= 1
                        }) {
                            Image(systemName: "minus.circle")
                                .font(.title2)
                                .foregroundColor(.red)
                        }
                        .buttonStyle(BorderlessButtonStyle())
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("Emoji Counter")
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}