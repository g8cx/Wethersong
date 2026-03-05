import SwiftUI

struct FogPlaylistView: View {
    
    let songs = [
        "A Sky Full of Stars",
        "Lovely",
        "Lost in the World",
        "Space Song"
    ]
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [
                Color.gray.opacity(0.7),
                Color.blue.opacity(0.4),
                Color.white
            ], startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
            
            VStack {
                Image(systemName: "cloud.fog.fill")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .foregroundColor(.white)
                    .padding()
                
                Text("Fog 🌫")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Spacer(minLength: 16)
                
                List(songs, id: \.self) { song in
                    HStack {
                        Image(systemName: "music.note.list")
                            .foregroundColor(.gray)
                        Text(song)
                            .foregroundColor(.white)
                    }
                }
                .scrollContentBackground(.hidden)
            }
        }
        .navigationTitle("Fog 🌫")
    }
}
