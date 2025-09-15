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
    @Published var showCamera = false
    @Published var showSettingsAlert = false
    @Published var avatarImage: UIImage?
    
    var selectedPhotoItem: PhotosPickerItem? {
        didSet {
            Task {
                await loadSelectedPhoto()
            }
        }
    }
    
        
    var isButtonDisabled: Bool {
        name.isEmpty
    }
    
    func showBirthdayScreen() {
        // TODO: Show Birthday Screen
    }
    
    func  handleCameraButtonTapped() {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            showCamera = true

        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { [weak self] granted in
                DispatchQueue.main.async {
                    if granted {
                        self?.showCamera = true
                    } else {
                        self?.showSettingsAlert = true
                    }
                }
            }

        case .denied, .restricted:
            showSettingsAlert = true

        @unknown default:
            showSettingsAlert = true
        }
    }
    
    @MainActor
    func loadSelectedPhoto() async {
        guard let item = selectedPhotoItem else { return }
        if let data = try? await item.loadTransferable(type: Data.self),
           let image = UIImage(data: data) {
            self.avatarImage = image
        }
    }

    func openAppSettings() {
        guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
        if UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url)
        }
    }
}
