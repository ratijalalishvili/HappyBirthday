//
//  DetailsViewModel.swift
//  HappyBirthday
//
//  Created by Rati Jalalishvili on 12.09.25.
//

import Foundation
import PhotosUI
import UIKit
import SwiftUI
import _PhotosUI_SwiftUI

final class DetailsViewModel: ObservableObject {
    @Published var name: String = ""
    @Published var birthDay: Date = Date.now
    @Published var showCamera = false
    @Published var showSettingsAlert = false
    @Published var avatarImage: UIImage?
    
    @Published var path = NavigationPath()
    
    
    var isButtonDisabled: Bool {
        name.isEmpty
    }
    
    var avatarSwiftImage: Image? {
        if let avatarImage = avatarImage {
            return Image(uiImage: avatarImage)
        } else {
            return nil
        }
    }
    
    var selectedPhotoItem: PhotosPickerItem? {
        didSet {
            Task {
                await loadSelectedPhoto()
            }
        }
    }
    
    private let store: BirthdayStore

    init(store: BirthdayStore = DiskBirthdayStore.shared) {
        self.store = store
        loadFromStore()
    }
    
    func loadFromStore() {
        do {
            if let profile = try store.load() {
                self.name = profile.name
                self.birthDay = profile.birthDay
                if let file = profile.imageFileName,
                   let img = store.loadImage(named: file) {
                    self.avatarImage = img
                }
            }
        } catch {
            print(error.localizedDescription)
        }
    }
    
    func showBirthdayScreen() {
        // Persist Profile for next app launches
        let profile = BirthdayProfile(name: name, birthDay: birthDay, imageFileName: nil)
        do {
            try store.save(profile: profile, image: avatarImage)
        } catch {
            print("Save error:", error)
        }
        
        // Navigate to Birthday Screeen
        path.append(Route.birthday)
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
