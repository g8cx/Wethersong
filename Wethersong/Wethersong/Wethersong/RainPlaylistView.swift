import SwiftUI

struct RainPlaylistView: View {
    
    let songs = [
        "Set Fire to the Rain",
        "Rain On Me",
        "November Rain",
        "Purple Rain"
    ]
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.blue.opacity(0.8), Color.cyan.opacity(0.7), Color.white],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack {
                Image(systemName: "cloud.rain.fill")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .foregroundColor(.white)
                    .padding()
                
                Text("Rain 🌧")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Spacer(minLength: 16)
                
                List(songs, id: \.self) { song in
                    HStack {
                        Image(systemName: "music.note.list")
                            .foregroundColor(.blue)
                        Text(song)
                            .foregroundColor(.white)
                    }
                }
                .scrollContentBackground(.hidden)
            }
        }
        .navigationTitle("Rain 🌧")
    }
}
