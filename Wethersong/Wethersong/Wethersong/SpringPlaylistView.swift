import SwiftUI

struct SpringPlaylistView: View {
    let songs = [
        "Cherry Blossom Waltz",
        "April Showers",
        "Fresh Breeze",
        "Morning Meadow",
        "Blooming Fields",
        "Spring Awakening"
    ]
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color.pink.opacity(0.6),
                    Color.green.opacity(0.7),
                    Color.white
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack {
                Image(systemName: "leaf.fill")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .foregroundColor(.white)
                    .padding()
                
                Text("Spring 🌱")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Spacer(minLength: 16)
                
                List(songs, id: \.self) { song in
                    HStack {
                        Image(systemName: "music.note.list")
                            .foregroundColor(.pink)
                        Text(song)
                            .foregroundColor(.white)
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .padding()
        }
        .navigationTitle("Spring 🌱")
    }
}

