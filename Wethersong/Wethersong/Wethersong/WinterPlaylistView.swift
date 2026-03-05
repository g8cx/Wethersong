import SwiftUI

struct WinterPlaylistView: View {
    
    let songs = [
        "Autumn",
        "Watermelon Sugar",
        "Island in the Sun",
        "Cake by the Ocean"
    ]
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.cyan.opacity(0.7), Color.blue.opacity(0.8), Color.white],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            VStack {
                Image(systemName: "snowflake")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .foregroundColor(.white)
                    .padding()
                
                Text("Winter ❄️")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Spacer(minLength: 16)
                
                List(songs, id: \.self) { song in
                    HStack {
                        Image(systemName: "music.note.list")
                            .foregroundColor(.cyan)
                        Text(song)
                            .foregroundColor(.white)
                    }
                }
                .scrollContentBackground(.hidden)
            }
        }
        .navigationTitle("Winter ❄️")
    }
}
