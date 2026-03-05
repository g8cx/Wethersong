import SwiftUI

struct AutumnPlaylistView: View {
    
    let songs = [
        "Autumn",
        "Watermelon Sugar",
        "Island in the Sun",
        "Cake by the Ocean"
    ]
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.orange, Color.red, Color.brown.opacity(0.7)]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack {
                Image(systemName: "leaf.fill")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .foregroundColor(.white)
                    .padding(.top)
                
                Text("Autumn 🍁")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Spacer(minLength: 16)
                
                List(songs, id: \.self) { song in
                    HStack {
                        Image(systemName: "music.note.list")
                            .foregroundColor(.orange)
                        Text(song)
                            .foregroundColor(.white)
                    }
                }
                .scrollContentBackground(.hidden)
            }
        }
        .navigationTitle("Autumn 🍁")
    }
}
