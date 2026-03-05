import SwiftUI

struct SummerPlaylistView: View {
    
    let songs = [
        "Summer",
        "Watermelon Sugar",
        "Island in the Sun",
        "Cake by the Ocean"
    ]
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.yellow.opacity(0.7), Color.green.opacity(0.7), Color.blue.opacity(0.5)], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack {
                Image(systemName: "sun.max.fill")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .foregroundColor(.white)
                    .padding()
                Text("Summer ☀️")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                Spacer(minLength: 16)
                List(songs, id: \.self) { song in
                    HStack {
                        Image(systemName: "music.note.list")
                            .foregroundColor(.yellow)
                        Text(song)
                            .foregroundColor(.white)
                    }
                }
                .scrollContentBackground(.hidden)
            }
        }
        .navigationTitle("Summer ☀️")
    }
}
