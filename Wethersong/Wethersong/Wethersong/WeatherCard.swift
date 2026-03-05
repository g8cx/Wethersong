import SwiftUI

struct WeatherCard: View {
    
    var title: String
    var icon: String
    var gradient: [Color]
    
    var body: some View {
        
        ZStack {
            
            RoundedRectangle(cornerRadius: 25)
                .fill(
                    LinearGradient(
                        colors: gradient,
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(height: 150)
                .shadow(radius: 8)
            
            VStack(spacing: 10) {
                
                Image(systemName: icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40)
                    .foregroundColor(.white)
                
                Text(title)
                    .font(.title3)
                    .fontWeight(.medium)
                    .foregroundColor(.white)
            }
        }
    }
}
