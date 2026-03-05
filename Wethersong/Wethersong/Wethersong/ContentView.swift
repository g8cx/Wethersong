import SwiftUI

struct ContentView: View {
    
    var body: some View {
        
        NavigationView {
            
            ZStack {
                
                LinearGradient(
                    colors: [
                        Color.blue.opacity(0.6),
                        Color.cyan.opacity(0.5),
                        Color.white
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                ScrollView {
                    
                    VStack(spacing: 30) {
                        
                        Text("Weather Playlists")
                            .font(.largeTitle)
                            .fontWeight(.semibold)
                            .padding(.top)
                        
                        LazyVGrid(
                            columns: [GridItem(), GridItem()],
                            spacing: 20
                        ) {
                            
                            NavigationLink(destination: SunnyPlaylistView()) {
                                WeatherCard(
                                    title: "Sunny",
                                    icon: "sun.max.fill",
                                    gradient: [Color.orange, Color.yellow]
                                )
                            }
                            
                            NavigationLink(destination: RainPlaylistView()) {
                                WeatherCard(
                                    title: "Rain",
                                    icon: "cloud.rain.fill",
                                    gradient: [Color.blue, Color.cyan]
                                )
                            }
                            
                            NavigationLink(destination: SnowPlaylistView()) {
                                WeatherCard(
                                    title: "Snow",
                                    icon: "snow",
                                    gradient: [Color.white, Color.blue.opacity(0.5)]
                                )
                            }
                            
                            NavigationLink(destination: FogPlaylistView()) {
                                WeatherCard(
                                    title: "Fog",
                                    icon: "cloud.fog.fill",
                                    gradient: [Color.gray, Color.black.opacity(0.5)]
                                )
                            }
                        }
                        VStack(spacing: 30) {
                            
                            Text("Also")
                                .font(.largeTitle)
                                .fontWeight(.semibold)
                                .padding(.top)
                            
                            LazyVGrid(
                                columns: [GridItem(), GridItem()],
                                spacing: 20
                            ) {
                                
                                NavigationLink(destination: SummerPlaylistView()) {
                                    WeatherCard(
                                        title: "Summer",
                                        icon: "sun.max.fill",
                                        gradient: [Color.yellow, Color.green]
                                    )
                                }
                                
                                NavigationLink(destination: AutumnPlaylistView()) {
                                    WeatherCard(
                                        title: "Autumn",
                                        icon: "wind",
                                        gradient: [Color.orange, Color.red]
                                    )
                                }
                                
                                NavigationLink(destination: WinterPlaylistView()) {
                                    WeatherCard(
                                        title: "Winter",
                                        icon: "snowflake",
                                        gradient: [Color.cyan, Color.white]
                                    )
                                }
                                
                                NavigationLink(destination: SpringPlaylistView()) {
                                    WeatherCard(
                                        title: "Spring",
                                        icon: "leaf.fill",
                                        gradient: [Color.pink, Color.green]
                                    )
                                }
                            }
                            .padding()
                            
                            Spacer()
                        }
                    }
                }
            }
        }
    }
}

