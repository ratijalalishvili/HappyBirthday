//
//  DetailsViewModel.swift
//  HappyBirthday
//
//  Created by Rati Jalalishvili on 12.09.25.
//

import Foundation
import PhotosUI
import UIKit
import _PhotosUI_SwiftUI

final class DetailsViewModel: ObservableObject {
    @Published var name: String = ""
    
    @Published var birthDay: Date = Date.now
    
    var selectedPhotoItem: PhotosPickerItem?
    
    @Published var avatarImage: UIImage?
        
    var isButtonDisabled: Bool {
        name.isEmpty
    }
    
    func showBirthdayScreen() {
        // TODO: Show Birthday Screen
    }
    
    func  handleCameraButtonTapped() {
        // TODO: Handle Camera opnening
    }
}
