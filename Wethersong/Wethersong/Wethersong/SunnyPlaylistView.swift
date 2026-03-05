import SwiftUI

struct SunnyPlaylistView: View {
    
    let songs = [
        "Here Comes the Sun",
        "Walking on Sunshine",
        "Good Vibrations",
        "Island in the Sun"
    ]
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color.orange.opacity(0.6),
                    Color.yellow.opacity(0.7),
                    Color.white
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack {
                Image(systemName: "sun.max.fill")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .foregroundColor(.white)
                    .padding()
                
                Text("Sunny ☀️")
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
            .padding()
        }
        .navigationTitle("Sunny ☀️")
    }
}
