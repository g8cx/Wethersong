import SwiftUI

struct WeatherButton: View {
    
    var image: String
    var color: Color
    
    var body: some View {
        
        ZStack {
            Circle()
                .fill(color.opacity(0.2))
                .frame(width: 120, height: 120)
            
            Image(systemName: image)
                .resizable()
                .scaledToFit()
                .frame(width: 60)
                .foregroundColor(color)
        }
    }
}
