import SwiftUI

struct GlosarioView: View {
    let terminos: [(nombre: String, definicion: String)] = [
        ("Comentarios", "Son notas que deja el programador"),
        ("Error", "Un error es una falla de syntaxis"),
        ("Playground", "Es como una IDE, un espacio para programar y ver nuestras aplicaciones."),
        ("Barra lateral de resultados", "Es, literalmente, una barra de resultados"),
        ("Asignación", "Es lo que significa una variable suele usarse el simbolo de (=)"),
        ("Constante", "Es un valor que es Constante, osease que nunca cambia."),
        ("Variable", "Una variable en cambio, es un valor que puede variar, cambiar o diferir."),
        ("Declaración", "Una Declaración es como vamos a definir una variable o constante, puede ser usada para llamarlas."),
        ("Identificador", "Es un identificador simplemente para nombrar variables."),
        ("Carácter", "Un caracter es un valor de forma de letras por asi decirlo."),
        ("Carácter de escape", "Podriamos resumirlos como espacios en blanco y suele verse como \\t"),
        ("Secuencia de escape", "Es el punto y aparte y suele ponerse como \\n "),
        ("Cadena", "Una cadena es una secuencia de texto que podemos modificar."),
        ("Interpolación de cadenas", "Es la modificacion de una cadena, por ejemplo tenemos una lista de amigos y queremos no escribirla 30 veces, entonces hacemos una cadena para amigos que se vaya cambiando."),
        ("Unicode", "Es como una base de reglas o como se deben hacer algunos syntaxis de codigo, por ejemplo hay unicode utf-8, que es el más utilizado."),
        ("Consola", "La consola es una interfaz IDE de las mas simples que existen, sirven para correr codigos, o bien para hacer correr funciones."),
        ("Depuración", "Es la accion que verifica que no existan errores en nuestro codigo."),
        ("Registro", "Un registro es la forma en que vamos a guardar por asi decirlo una lista, quiero guardar un registro de Apellidos, de numeros, por ejemplo."),
        ("Print", "El print se traduce como imprimir, y se utiliza para mostrar en la consola caracteres o numeros."),
        ("Simulador", "Un simulador es una consola o una IDE que puede simular un dispositivo, por ejemplo un celular en una computadora."),
        ("Inspector de atributos", "Es una ventanita que se nos muestra algunas variables, las cuales podemos modificar ya sea su color, tamaño, etc"),
        ("StoryBoard", "Podria declararse como un prototipo de nuestra aplicación, es visual y podemos ver el posible resutlado."),
        ("Abstracción", "Es un proceso que ignora detalles innecesarios y se centra en los escenciales."),
        ("Función", "Una funcion es una accion que queremos hacer, por ejemplo un proceso."),
        ("Algoritmo", "Un Algoritmo significa la forma de hacer un proceso, la logica de ese proceso."),
        ("API", "Las API son paquetes de procesos que podemos usar en nuestro codigo, podemos descargarlos o usar directamente algunos que ya tenemos por default."),
        ("Inmutable", "Se utiliza para objetos, y si es inmutable significa que no se puede modificar"),
        ("Mutable", "Si un objeto es mutable es modificable.")
    ]
    
    @State private var searchText = ""
    @State private var showSuggestions = false
    
    var terminosFiltrados: [(nombre: String, definicion: String)] {
        if searchText.isEmpty {
            return terminos
        }
        return terminos.filter { $0.nombre.lowercased().contains(searchText.lowercased()) }
    }
    
    var sugerencias: [(nombre: String, definicion: String)] {
        if searchText.isEmpty {
            return []
        }
        return terminos.filter { $0.nombre.lowercased().hasPrefix(searchText.lowercased()) }
    }
    
    var body: some View {
        VStack {
            Text("Glosario de Términos")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top, 20)
                .padding(.bottom, 10)
            
            // Barra de búsqueda
            VStack(spacing: 0) {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(.gray)
                    
                    TextField("Buscar término...", text: $searchText)
                        .textFieldStyle(.plain)
                        .autocorrectionDisabled()
                        .onChange(of: searchText) { _ in
                            showSuggestions = !searchText.isEmpty && !sugerencias.isEmpty
                        }
                    
                    if !searchText.isEmpty {
                        Button(action: {
                            searchText = ""
                            showSuggestions = false
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.gray)
                        }
                    }
                }
                .padding(10)
                .background(Color(UIColor.secondarySystemBackground))
                .cornerRadius(10)
                .padding(.horizontal)
                
                // Sugerencias de autocompletado
                if showSuggestions {
                    VStack(alignment: .leading, spacing: 0) {
                        ForEach(sugerencias.prefix(3), id: \.nombre) { sugerencia in
                            Button(action: {
                                searchText = sugerencia.nombre
                                showSuggestions = false
                            }) {
                                HStack {
                                    Image(systemName: "magnifyingglass")
                                        .foregroundColor(.gray)
                                        .font(.caption)
                                    Text(sugerencia.nombre)
                                        .foregroundColor(.primary)
                                    Spacer()
                                }
                                .padding(.horizontal)
                                .padding(.vertical, 8)
                            }
                            .buttonStyle(.plain)
                            
                            if sugerencia.nombre != sugerencias.prefix(3).last?.nombre {
                                Divider()
                            }
                        }
                    }
                    .background(Color(UIColor.secondarySystemBackground))
                    .cornerRadius(10)
                    .shadow(radius: 3)
                    .padding(.horizontal)
                    .padding(.top, 5)
                }
            }
            
            if terminosFiltrados.isEmpty {
                Spacer()
                Text("No se encontraron términos")
                    .foregroundColor(.secondary)
                    .font(.title3)
                Spacer()
            } else {
                Text("Desliza para la derecha para ver más términos")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.bottom, 20)
                    .padding(.top, 10)
                
                TabView {
                    ForEach(terminosFiltrados, id: \.nombre) { termino in
                        VStack(spacing: 20) {
                            Text(termino.nombre)
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.brown)
                                .shadow(color: .white, radius: 0, x: -1, y: -1)
                                .shadow(color: .white, radius: 0, x: 1, y: -1)
                                .shadow(color: .white, radius: 0, x: -1, y: 1)
                                .shadow(color: .white, radius: 0, x: 1, y: 1)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                            
                            Text(termino.definicion)
                                .font(.title3)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 30)
                                .frame(maxWidth: .infinity)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color(UIColor.secondarySystemBackground))
                                .shadow(radius: 5)
                        )
                        .padding()
                    }
                }
                .tabViewStyle(.page)
                .indexViewStyle(.page(backgroundDisplayMode: .always))
            }
        }
    }
}

struct GlosarioView_Previews: PreviewProvider {
    static var previews: some View {
        GlosarioView()
    }
}
