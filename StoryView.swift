import SwiftUI

struct StoryView: View{
    var body: some View{
        ScrollView{ //Scrolleo
            VStack{
                Group{
                    Text("Me llamo dani")
                        .font(.largeTitle)
                    Text("Estudiante y programador")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Divider() //Rayita
                }
                Text("Soy una persona bastate curiosa, también me considero bastante interactiva en el hecho que no puedo estar ni un segundo sin nada que hacer, o juego o me pongo a programar, algo que mantenga mi mente ocupada.")
                Divider()
                    .padding([.top, .bottom])
                Text("Más sobre mí: mis hobbies")
                    .padding(.bottom)
                Group{
                    HStack{
                        Text("Programar")
                        Image("cirno")
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(15)
                            .scaledToFit()
                            .clipShape(Rectangle())
                            .overlay(Rectangle() .stroke(.green, style: StrokeStyle(lineWidth:5)))
                            .frame(width:400,height: 400)
                    }
                }
                Group{
                    Text("Me gusta programar")
                        .font(.title3)
                        .foregroundColor(.cyan)
                    Text("Es uno de mis hobbies, y no solo eso ya que también va a ser de lo que me voy a dedicar por el resto de mi vida, o bueno tengo planeado que solo poquito.")
                        .italic()
                    Divider()
                }
                
                
            
                    
                
                    
                Group{
                    HStack{
                        Text("Ilustración")
                        Image("ilust")
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(15)
                            .scaledToFit()
                            .clipShape(Rectangle())
                            .overlay(Rectangle() .stroke(.blue, style: StrokeStyle(lineWidth:5)))
                            .frame(width:400,height: 400)
                    }
                }
                Group{
                    Text("Me gusta vender comisiones.")
                        .font(.title3)
                        .foregroundColor(.cyan)
                    Text("Uno de mis hobbies principales es hacer ilustraciones, en general creación de personajes y la ilustracioón de los mismos, también me gusta porque gano dinero.")
                        .italic()
                    Divider()
                }
                
                
                
                
                
            }
            
            .padding()
            .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/)
            .background(Image("fondo").opacity(0.05))
            .background(in:
                            RoundedRectangle(cornerRadius: 25))
            .padding()

            
            .padding()
            .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/)
            .background(in:
                            RoundedRectangle(cornerRadius: 16))
            .padding()
            
        }   
    }
}
struct StoryView_Preview: PreviewProvider {
static var previews: some View {
StoryView()
}
} 


