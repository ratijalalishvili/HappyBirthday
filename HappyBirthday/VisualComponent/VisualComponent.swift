//
//  VisualComponent.swift
//  HappyBirthday
//
//  Created by Rati Jalalishvili on 15.09.25.
//

import SwiftUI
enum VisualComponent {

    // MARK: - Numbers
    enum Number: String, CaseIterable {
        case n0 = "0", n1 = "1", n2 = "2", n3 = "3", n4 = "4", n5 = "5"
        case n6 = "6", n7 = "7", n8 = "8", n9 = "9", n10 = "10", n11 = "11", n12 = "12"
        
        var image: Image { Image(rawValue) }
    }

    // MARK: - Camera Icons
    fileprivate enum CameraIcon {
        case blue, green, yellow
        
        var image: Image {
            switch self {
            case .blue:   return Image("Camera_icon_blue")
            case .green:  return Image("Camera_icon_green")
            case .yellow: return Image("Camera_icon_yellow")
            }
        }
    }

    // MARK: - Placeholders
    fileprivate enum Placeholder {
        case blue, green, yellow
        
        var image: Image {
            switch self {
            case .blue:   return Image("Default_place_holder_blue")
            case .green:  return Image("Default_place_holder_green")
            case .yellow: return Image("Default_place_holder_yellow")
            }
        }
    }
    
    // MARK: - Background
    fileprivate enum Background {
        case blue, green, yellow
        
        var image: Image {
            switch self {
            case .blue:   return Image("elephant")
            case .green:  return Image("fox")
            case .yellow: return Image("crane")
            }
        }
    }

    // MARK: - Other Media
    static var leftSwirls: Image { Image("Left swirls") }
    static var rightSwirls: Image { Image("Right swirls") }
    static var nanitLogo: Image { Image("Nanit logo") }

    // MARK: - Colors
    enum Colors {
        static var bluePrimary: Color { Color("blue_primary") }
        static var blueSecondary: Color { Color("blue_secondary") }
        static var greenPrimary: Color { Color("green_primary") }
        static var greenSecondary: Color { Color("green_secondary") }
        static var yellowPrimary: Color { Color("yellow_primary") }
        static var yellowSecondary: Color { Color("yellow_secondary") }
        static var pink: Color { Color("pink")}
    }
}

enum UISet: CaseIterable {
    case yellow
    case green
    case blue
    
    var secondaryColor: Color {
        switch self {
        case .yellow:
            VisualComponent.Colors.yellowSecondary
        case .green:
            VisualComponent.Colors.greenSecondary
        case .blue:
            VisualComponent.Colors.blueSecondary
        }
    }
    
    var primaryColor: Color {
        switch self {
        case .yellow:
            VisualComponent.Colors.yellowPrimary
        case .green:
            VisualComponent.Colors.greenPrimary
        case .blue:
            VisualComponent.Colors.bluePrimary
        }
    }
    
    var placeHolderImage: Image {
        switch self {
        case .yellow:
            VisualComponent.Placeholder.yellow.image
        case .green:
            VisualComponent.Placeholder.green.image
        case .blue:
            VisualComponent.Placeholder.blue.image
        }
    }
    
    var cameraImage: Image {
        switch self {
        case .yellow:
            VisualComponent.CameraIcon.yellow.image
        case .green:
            VisualComponent.CameraIcon.green.image
        case .blue:
            VisualComponent.CameraIcon.blue.image
        }
    }
    
    var background: Image {
        switch self {
        case .yellow:
            VisualComponent.Background.yellow.image
        case .green:
            VisualComponent.Background.green.image
        case .blue:
            VisualComponent.Background.blue.image
        }
    }
}
