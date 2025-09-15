//
//  AvatarView.swift
//  HappyBirthday
//
//  Created by Rati Jalalishvili on 15.09.25.
//

import Foundation
import SwiftUI

struct AvatarCircle: View {
    let image: Image?
    let placeholder: Image
    let cameraImage: Image
    let showCameraIcon: Bool
    let diameter: CGFloat
    let borderColor: Color
    var onCameraTap: (() -> Void)? = nil

    private let iconSize: CGFloat = 36
    private let theta: CGFloat = .pi / 4  // 45°

    var body: some View {
        ZStack {
            (image ?? placeholder)
                .resizable()
                .frame(width: diameter, height: diameter)
                .clipShape(Circle())
                .overlay(
                    Circle().stroke(borderColor, lineWidth: 4)
                )
                .overlay(alignment: .topLeading) {
                    GeometryReader { proxy in
                        let w = proxy.size.width
                        let h = proxy.size.height
                        let r = min(w, h) / 2
                        let cx = w / 2
                        let cy = h / 2
                        let x = cx + r * cos(theta)
                        let y = cy - r * sin(theta)
                        if showCameraIcon {
                            Button(action: { onCameraTap?() }) {
                                cameraImage
                                    .resizable()
                                    .scaledToFit()
                                    .padding(4)
                                    .frame(width: iconSize, height: iconSize)
                            }
                            .position(x: x, y: y)
                            .contentShape(Rectangle())
                            .zIndex(1)
                        }
                    }
                    .frame(width: diameter, height: diameter)
                }
        }
    }
}
