//
//  ViewModel.swift
//  SideAnimation
//
//  Created by Vagner Reis on 26/09/25.
//

import Foundation
import SwiftUI

@Observable
class ViewModel {
    var metrics = LayoutMetrics()
}

@Observable
class LayoutMetrics {
    
    // MARK: Properties
    var offset: CGFloat = 0
    
    var spacing: CGFloat = 1.4
    
    var sideIsVisible = false
    
    // MARK: Methods
    
    // gestures
    private func sideOnChanged(_ value: DragGesture.Value, geometry: GeometryProxy) {
        if value.translation.width < 0 {
            offset = (geometry.size.width / spacing) + value.translation.width
            sideAnimationToggle(false)
        }
    }
    
    private func sideOnEnded(_ value: DragGesture.Value, geometry: GeometryProxy) {
        if value.translation.width < 0 {
            withAnimation {
                offset = 0
            }
        } else {
            withAnimation {
                // Final spacing
                offset = geometry.size.width / spacing
            }
        }
    }
    
    func onSideDragGesture(geomety: GeometryProxy) -> some Gesture {
        DragGesture()
            .onChanged { value in
                self.sideOnChanged(value, geometry: geomety)
            }
            .onEnded { value in
                self.sideOnEnded(value, geometry: geomety)
            }
    }
    
    private func homeOnChanged(_ value: DragGesture.Value, geometry: GeometryProxy) {
        if value.translation.width > 0 {
            offset = value.translation.width
            sideAnimationToggle(true)
        }
    }
    
    private func homeOnEnded(_ value: DragGesture.Value, geometry: GeometryProxy) {
        if value.translation.width > 100 {
            withAnimation {
                offset = geometry.size.width / spacing
            }
        } else {
            withAnimation {
                // Final spacing
                offset = 0
            }
        }
    }
    
    func onHomeDragGesture(geomety: GeometryProxy) -> some Gesture {
        DragGesture()
            .onChanged { value in
                self.homeOnChanged(value, geometry: geomety)
            }
            .onEnded { value in
                self.homeOnEnded(value, geometry: geomety)
            }
    }
    
    // Commands
    
    func toggleSidbar(geometry: GeometryProxy) {
        withAnimation {
            if sideIsVisible {
                offset = 0
                sideAnimationToggle(false)
                return
            }
            
            offset = geometry.size.width / spacing
            sideAnimationToggle(true)
        }
    }
    
    func sideAnimationToggle(_ value: Bool) {
        withAnimation {
            sideIsVisible = value
        }
    }
    
}
