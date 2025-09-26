//
//  ContentView.swift
//  SideAnimation
//
//  Created by Vagner Reis on 26/09/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var viewModel: ViewModel = .init()
    
    var body: some View {
        GeometryReader { geometry in
            HStack(spacing: 0) {
                SideView(geometry: geometry)
                HomeView(geometry: geometry)
            }
            .offset(x: -geometry.size.width)
        }
        .environment(viewModel.metrics)
    }
}

struct SideView: View {
    
    private var geometry: GeometryProxy
    
    @Environment(LayoutMetrics.self) var metrics: LayoutMetrics
    
    init(geometry: GeometryProxy) {
        self.geometry = geometry
    }
    
    var body: some View {
        ZStack {
            SideContentView()
               // Calc Spacing
                .padding(.leading, geometry.size.width - (geometry.size.width / metrics.spacing))
        }
        // This block content clicks
        .allowsHitTesting(false)
            .frame(width: geometry.size.width, height: geometry.size.height)
            .background(.white)
            .offset(x: metrics.offset)
            .gesture(metrics.onSideDragGesture(geomety: geometry))
    }
}

struct HomeView: View {
    
    private var geometry: GeometryProxy
    
    @Environment(LayoutMetrics.self) var metrics: LayoutMetrics
    
    init(geometry: GeometryProxy) {
        self.geometry = geometry
    }
    
    var body: some View {
        ZStack {
            VStack {
                HStack {
                    Button {
                        metrics.toggleSidbar(geometry: geometry)
                        
                    } label: {
                        Image(systemName: "list.triangle")
                            .foregroundStyle(.black)
                            .font(.title2)
                            .fontWeight(.semibold)
                    }
                    
                    Spacer()
                    
                    Button {
                        
                    } label: {
                        Label("Home Page", systemImage: "house.fill")
                            .foregroundStyle(.pink)
                            .padding(.vertical, 8)
                            .padding(.horizontal, 16)
                            .background(.pink.opacity(0.2))
                            .clipShape(.capsule)
                        
                    }
                    .padding(.trailing, 32)

                    
                    Spacer()

                }
                
                Spacer()
            }
            .padding(.leading)
            
            Color.black.opacity(metrics.sideIsVisible ? 0.3 : 0)
                .ignoresSafeArea()
                .onTapGesture {
                     
                    withAnimation {
                        metrics.offset = 0
                    }
                    
                    DispatchQueue.main.asyncAfter(wallDeadline: .now() + .milliseconds(180)) {
                        metrics.sideAnimationToggle(false)
                    }
                    
                }
        }

            .frame(width: geometry.size.width, height: geometry.size.height)
            .background(.black.opacity(0.05))
            .offset(x: metrics.offset)
            .gesture(metrics.onHomeDragGesture(geomety: geometry))
    }
}


struct SideOptions: Identifiable {
    var id = UUID()
    var title: String
    var systemImage: String
}

private let options = [
    SideOptions(title: "Início", systemImage: "house"),
    SideOptions(title: "Perfil", systemImage: "person.circle"),
    SideOptions(title: "Configurações", systemImage: "gearshape"),
    SideOptions(title: "Favoritos", systemImage: "star"),
    SideOptions(title: "Ajuda", systemImage: "questionmark.circle")
]

struct SideContentView: View {
    var body: some View {
        List {
            ForEach(options) { item in
                Button {
                    
                } label: {
                    Label(item.title, systemImage: item.systemImage)
                }
                .listRowSeparator(.hidden)

            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .background(.clear)
    }
}


#Preview {
    ContentView()
}
