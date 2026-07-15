
import SwiftUI

struct ContentView: View {
    let predatore = Predators()
    
    @State var searchText: String = ""
    @State var alphabetical = false
    @State var currentSelection = APType.all

    
    var fitredDinos: [ApexPredator] {
        predatore.filter(by: currentSelection)
        predatore.sort(by: alphabetical)
        return predatore.search(for: searchText)
    }
    
    var body: some View {
        NavigationStack {
            List(fitredDinos) { predatore in
                NavigationLink {
                    Image(predatore.image)
                        .resizable()
                        .scaledToFit()
                } label: {
                    HStack {
                        Image(predatore.image)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                            .shadow(color: .white,radius: 1)
                        
                        VStack(alignment: .leading){
                            Text(predatore.name)
                                .fontWeight(.bold)
                            Text(predatore.type.rawValue.capitalized)
                                .font(.subheadline)
                                .fontWeight(.medium)
                                .padding(.horizontal, 13)
                                .padding(.vertical, 5)
                                .background(predatore.type.backgroundColor)
                                .clipShape(.capsule)
                        }
                    }
                }
            }
            .navigationTitle(Text("Apex Predators"))
            .searchable(text: $searchText)
            .autocorrectionDisabled()
            .animation(.default, value: searchText)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        withAnimation {
                            alphabetical.toggle()
                        }
                        
                    } label: {
                        Image(systemName: alphabetical ? "film" : "textformat")
                            .symbolEffect(.bounce, value: alphabetical)
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        Picker("Filter", selection: $currentSelection.animation()) {
                            ForEach(APType.allCases) {
                                type in
                                Label(type.rawValue.capitalized, systemImage: type.icon)
                            }
                        }
                    } label: {
                        Image(systemName: "slider.horizontal.3")
                    }
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
