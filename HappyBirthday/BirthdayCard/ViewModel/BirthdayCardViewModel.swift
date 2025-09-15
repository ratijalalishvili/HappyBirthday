//
//  BirthdayCardViewModel.swift
//  HappyBirthday
//
//  Created by Rati Jalalishvili on 15.09.25.
//

import Foundation
import SwiftUI
import _PhotosUI_SwiftUI
import PhotosUI

class BirthdayCardViewModel: ObservableObject {
    @Published var title: String = ""
    @Published var bottomText: String = ""
    @Published var avatar: Image?
    @Published var numberString = "0"
    @Published var isShowingCamera = false
    var capturedImage: UIImage? {
        didSet {
            saveToStore(capturedImage)
        }
    }
    
    private var name: String
    private var birthDay: Date
    
    init(name: String, birthDay: Date, avatar: Image? = nil) {
        self.avatar = avatar
        self.name = name
        self.birthDay = birthDay
        generateTitle()
        generateBottomText()
    }
    
    func generateTitle() {
        title = "TODAY \(name.uppercased()) IS"
    }
    
    func generateBottomText() {
        let calendar = Calendar.current
        let now = Date()
        
        let components = calendar.dateComponents([.month, .year], from: birthDay, to: now)
        
        if let years = components.year, years >= 1 {
            bottomText = "YEARS OLD"
            numberString = "\(years)"
        } else if let months = components.month {
            bottomText = "MONTHS OLD"
            numberString = "\(months)"
        } else {
            bottomText = ""
            numberString = "0"
        }
    }
    
    func changeAvatarTapped() {
        isShowingCamera = true
    }
    
    func saveToStore(_ image: UIImage?) {
        guard let image = image else { return }
        let store = DiskBirthdayStore.shared
        
        let profile = BirthdayProfile(name: name, birthDay: birthDay, imageFileName: nil)
        do {
            try store.save(profile: profile, image: image)
            avatar = Image(uiImage: image)
        } catch {
            print("Save error:", error)
        }
    }
}
