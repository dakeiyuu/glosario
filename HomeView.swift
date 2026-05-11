import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack{
            Text("Me dicen Dani")
                .font(.largeTitle)
                .fontWeight(/*@START_MENU_TOKEN@*/.bold/*@END_MENU_TOKEN@*/)
                .padding()
            Image("foto")
                .resizable()
                .scaledToFit()
                .clipShape(/*@START_MENU_TOKEN@*/Circle()/*@END_MENU_TOKEN@*/)
                .overlay(Circle() .stroke(.white, style: StrokeStyle(lineWidth:10))
                )
            Text("Dania Montserrat Perez Ortiz")
                .font(.largeTitle)
                .foregroundColor(.white)
                .padding(20)
                .background(Color(Color.brown))
                .cornerRadius(45)
            HStack{
                Image(systemName: "sun.min.fill")
                    .foregroundColor(.white)
                    .padding()
                    .font(.largeTitle)
                Text("Me gusta el choripan")
                    .foregroundStyle(.white)
                    .padding()
                    .font(.largeTitle)
                Image(systemName: "sun.min.fill")
                    .foregroundColor(.white)
                    .padding()
                    .font(.largeTitle)
            }
        }
    
        .padding()
        .background(Image("fondo").opacity(0.2))
        .scaledToFit()
    }
}

struct HomeView_Previews: PreviewProvider {
 static var previews: some View{
 HomeView()
 }
 }
 
