import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView{ //solo etiquetas, texto e imagen
            
            HomeView()
                .tabItem{
                    Label("Inicio", systemImage: "star.circle.fill")
                }
            
            StoryView()
                .tabItem{
                    Label("Mi historia", systemImage: "quote.bubble.fill")
                }

            
            FavoriteView()
                .tabItem{
                    Label("Gustos", systemImage: "hand.thumbsup")
                }
            
            GlosarioView()
                .tabItem {
                    Label("Glosario", systemImage: "book.fill")
                }

        }
    }
}

struct ContentView_Previews: PreviewProvider{
    static var previews: some View{
        ContentView()
    }
}

